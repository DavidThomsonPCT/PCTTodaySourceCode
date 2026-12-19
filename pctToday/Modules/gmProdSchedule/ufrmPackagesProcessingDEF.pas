unit ufrmPackagesProcessingDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Data.DB, FireDAC.Comp.Client, FireDAC.Comp.DataSet, cxLabel, Vcl.Grids,
  Vcl.DBGrids, System.Actions, Vcl.ActnList, Vcl.StdCtrls, cxCurrencyEdit,
  cxDBEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, dxmdaset, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, PCTExpandAll, PCTCollapseAll, PCTPrintPreview,
  PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  cxCheckBox, System.UITypes;

type
  TfrmPackagesProcessingDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryLoadOptions: TFDQuery;
    mSelections: TdxMemData;
    mSelectionsOptionID: TIntegerField;
    mSelectionsOptionsCategoryID: TIntegerField;
    mSelectionsOptionCategory: TStringField;
    mSelectionsOptionsSubCategoryID: TIntegerField;
    mSelectionsOptionSubCategory: TStringField;
    mSelectionsOptionDescription: TStringField;
    mSelectionsOptionCode: TStringField;
    mSelectionsSelected: TBooleanField;
    mSelectionsSortOrder: TIntegerField;
    dsSelections: TDataSource;
    cmdSavePackages: TFDCommand;
    mSelectionsPackageID: TIntegerField;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel3: TcxLabel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    PCTPrint1: TPCTPrint;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    grdOptions: TcxGrid;
    tvOptions: TcxGridDBTableView;
    tvOptionsRecId: TcxGridDBColumn;
    tvOptionsOptionID: TcxGridDBColumn;
    tvOptionsOptionsCategoryID: TcxGridDBColumn;
    tvOptionsOptionCategory: TcxGridDBColumn;
    tvOptionsOptionsSubCategoryID: TcxGridDBColumn;
    tvOptionsOptionSubCategory: TcxGridDBColumn;
    tvOptionsOptionDescription: TcxGridDBColumn;
    tvOptionsOptionCode: TcxGridDBColumn;
    tvOptionsSortOrder: TcxGridDBColumn;
    tvOptionsSelected: TcxGridDBColumn;
    lvOptions: TcxGridLevel;
    mSelectionsCountSelected: TIntegerField;
    tvOptionsCountSelected: TcxGridDBColumn;
    cxLabel1: TcxLabel;
    edtAdjustment: TcxDBCurrencyEdit;
    cmdNewPackage: TFDCommand;
    qryPackages: TFDQuery;
    dsPackages: TDataSource;
    cbPackageID: TcxDBLookupComboBox;
    mSelectionsAdjustment: TFloatField;
    updAdjustment: TFDCommand;
    btnAdd: TButton;
    acNew: TAction;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure dsSelectionsUpdateData(Sender: TObject);
    procedure tvOptionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvOptionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOptionsPriceGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure cbPackageIDPropertiesChange(Sender: TObject);
    procedure cbPackageIDPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure acNewExecute(Sender: TObject);
  private
    FProjectID, FPackageID : integer;
    FSelectionsChanged: boolean;
    procedure GetPackageOptions;
    procedure SaveSelections;
    procedure CreateNewPackage(const aPackageName:String);
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmPackagesProcessingDEF: TfrmPackagesProcessingDEF;

implementation

{$R *.dfm}

uses udmOptions, ufrmProjectPackages;

procedure TfrmPackagesProcessingDEF.acCancelExecute(Sender: TObject);
begin
  FSelectionsChanged := False;
  GetPackageOptions;
end;

procedure TfrmPackagesProcessingDEF.acNewExecute(Sender: TObject);
var
  frmProjectPackages: TfrmProjectPackages;
begin
  frmProjectPackages := TfrmProjectPackages.Create(Self);
  try
    frmProjectPackages.ProjectID := FProjectID;
    frmProjectPackages.ShowModal;
  finally
    frmProjectPackages.Release;
  end;
  GetPackageOptions;
end;

procedure TfrmPackagesProcessingDEF.acSaveExecute(Sender: TObject);
begin
  if FPackageID = 0 then
    MessageDlg('Please Select a Package.', mtError, [mbOK], 0)
  else
    SaveSelections;
end;

procedure TfrmPackagesProcessingDEF.ActionList1Update(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
     (mSelections.Active and ((mSelections.State in [dsEdit, dsinsert]) or FSelectionsChanged)) ;

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPackagesProcessingDEF.cbPackageIDPropertiesChange(
  Sender: TObject);
begin
  FPackageID := StrToIntDef(VarToStr(TcxLookupComboBox(Sender).EditValue),0);
  GetPackageOptions;
end;

procedure TfrmPackagesProcessingDEF.cbPackageIDPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  CreateNewPackage(AText);
end;

procedure TfrmPackagesProcessingDEF.CreateNewPackage(
  const aPackageName: String);
begin
  cmdNewPackage.ParamByName('ProjectID').AsInteger := FProjectID;
  cmdNewPackage.ParamByName('PackageName').AsString := aPackageName;
  cmdNewPackage.ParamByName('Adjustment').AsFloat := edtAdjustment.Value;
  cmdNewPackage.Execute();

  qryPackages.Close;
  qryPackages.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPackages.Open();

  GetPackageOptions;
end;

procedure TfrmPackagesProcessingDEF.dsSelectionsUpdateData(Sender: TObject);
begin
  FSelectionsChanged := True;
end;

procedure TfrmPackagesProcessingDEF.FormShow(Sender: TObject);
begin
  qryPackages.Close;
  qryPackages.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPackages.Open();

  GetPackageOptions;
end;

procedure TfrmPackagesProcessingDEF.GetPackageOptions;
begin
  Screen.Cursor := crSQLWait;

  mSelections.DisableControls;

  mSelections.Close;
  mSelections.Open;

  qryLoadOptions.Close;
  qryLoadOptions.ParamByName('PackageID').AsInteger := FPackageID;
  qryLoadOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  qryLoadOptions.Open;
  while not qryLoadOptions.eof do
  begin
    mSelections.Insert;
	  mSelections.FieldByName('PackageID').AsInteger := qryLoadOptions.FieldByName('PackageID').AsInteger;
	  mSelections.FieldByName('OptionID').AsInteger := qryLoadOptions.FieldByName('OptionID').AsInteger;
	  mSelections.FieldByName('OptionsCategoryID').AsInteger := qryLoadOptions.FieldByName('OptionsCategoryID').AsInteger;
	  mSelections.FieldByName('OptionsSubCategoryID').AsInteger := qryLoadOptions.FieldByName('OptionsSubCategoryID').AsInteger;
	  mSelections.FieldByName('OptionCategory').AsString := qryLoadOptions.FieldByName('OptionCategory').AsString;
	  mSelections.FieldByName('OptionSubCategory').AsString := qryLoadOptions.FieldByName('OptionSubCategory').AsString;
	  mSelections.FieldByName('OptionDescription').AsString := qryLoadOptions.FieldByName('OptionDescription').AsString;
	  mSelections.FieldByName('OptionCode').AsString := qryLoadOptions.FieldByName('OptionCode').AsString;
    mSelections.FieldByName('Selected').AsBoolean := qryLoadOptions.FieldByName('Selected').AsBoolean;
    mSelections.FieldByName('CountSelected').AsInteger := qryLoadOptions.FieldByName('CountSelected').AsInteger;
	  mSelections.FieldByName('SortOrder').AsInteger := qryLoadOptions.FieldByName('SortOrder').AsInteger;
	  mSelections.FieldByName('Adjustment').AsFloat := qryLoadOptions.FieldByName('Adjustment').AsFloat;
    mSelections.Post;

    qryLoadOptions.Next;
  end;
  qryLoadOptions.Close;

  mSelections.First;
  mSelections.EnableControls;
  tvOptions.Controller.FocusedRowIndex := 0;
  tvOptions.DataController.Groups.FullExpand;

  Screen.Cursor := crDefault;
end;

procedure TfrmPackagesProcessingDEF.SaveSelections;
begin
  //if SelectionsValid then
  if mSelections.State in [dsEdit, dsinsert] then mSelections.Post;
  begin
    mSelections.DisableControls;
    mSelections.First;
    updAdjustment.ParamByName('PackageID').AsInteger := mSelections.FieldByName('PackageID').AsInteger;
    updAdjustment.ParamByName('Adjustment').AsFloat := edtAdjustment.Value;
    updAdjustment.Execute();

    while not mSelections.eof do
    begin
      cmdSavePackages.ParamByName('PackageID').AsInteger := mSelections.FieldByName('PackageID').AsInteger;
      cmdSavePackages.ParamByName('OptionID').AsInteger := mSelections.FieldByName('OptionID').AsInteger;
      cmdSavePackages.ParamByName('Selected').AsBoolean := mSelections.FieldByName('Selected').AsBoolean;
      cmdSavePackages.Execute;
      mSelections.Next;
    end;
    FSelectionsChanged := False;
    mSelections.EnableControls;
    GetPackageOptions;
  end;
end;

procedure TfrmPackagesProcessingDEF.tvOptionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPackagesProcessingDEF.tvOptionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvOptionsSelected) then AAllow := True;
end;

procedure TfrmPackagesProcessingDEF.tvOptionsPriceGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  fPrice: Double;
begin
  if TryStrToFloat(AText, fPrice) then AText := FormatCurr('$,0',fPrice);
end;

end.
