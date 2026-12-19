unit ufrmEmployeeSkillMatrix;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, Vcl.ComCtrls,
  PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Datasnap.DBClient, Datasnap.Provider, Data.Win.ADODB, cxCurrencyEdit,
  cxTextEdit, cxImageComboBox, System.Actions, Vcl.ActnList, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPSContainerLnk,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.UITypes, dxPScxEditorLnks, Vcl.Grids, Vcl.DBGrids;

type
  TfrmEmployeeSkillMatrix = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    ToolButton4: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    tvSkills: TcxGridDBTableView;
    lvSkills: TcxGridLevel;
    grdSkills: TcxGrid;
    dsSkills: TDataSource;
    tvSkillsEmployeeID: TcxGridDBColumn;
    tvSkillsFullName: TcxGridDBColumn;
    tvSkillsHomeDept: TcxGridDBColumn;
    tvSkillsEngineering: TcxGridDBColumn;
    tvSkillsMilling: TcxGridDBColumn;
    tvSkillsFaceFrame: TcxGridDBColumn;
    tvSkillsNailing: TcxGridDBColumn;
    tvSkillsSanding: TcxGridDBColumn;
    tvSkillsDoor: TcxGridDBColumn;
    tvSkillsFinishing: TcxGridDBColumn;
    tvSkillsFinishingSwing: TcxGridDBColumn;
    tvSkillsCustom: TcxGridDBColumn;
    tvSkillsFinalAssembly: TcxGridDBColumn;
    tvSkillsStorage: TcxGridDBColumn;
    tvSkillsWorkOrder: TcxGridDBColumn;
    tvSkillsMouldingMaintenance: TcxGridDBColumn;
    ActionList1: TActionList;
    dxPrinter: TdxComponentPrinter;
    dxPrinterLink1: TdxCustomContainerReportLink;
    datSkills: TFDQuery;
    datSkillsEmployeeID: TIntegerField;
    datSkillsFullName: TWideStringField;
    datSkillsHomeDept: TWideStringField;
    datSkillsEngineering: TStringField;
    datSkillsMilling: TStringField;
    datSkillsFaceFrame: TStringField;
    datSkillsNailing: TStringField;
    datSkillsSanding: TStringField;
    datSkillsDoor: TStringField;
    datSkillsFinishing: TStringField;
    datSkillsCustom: TStringField;
    datSkillsFinalAssembly: TStringField;
    datSkillsStorage: TStringField;
    datSkillsWorkOrder: TStringField;
    datSkillsMouldingMaintenance: TStringField;
    acSave: TAction;
    acCancel: TAction;
    datCrossTrained: TFDQuery;
    ToolButton5: TToolButton;
    ToolButton8: TToolButton;
    acAdd: TAction;
    datSkillsFinishingSwingShift: TStringField;
    procedure FormShow(Sender: TObject);
    procedure tvSkillsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSkillsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure datSkillsAfterOpen(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acAddExecute(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
  private
    { Private declarations }
    procedure SaveSkills;
  public
    { Public declarations }
  end;

var
  frmEmployeeSkillMatrix: TfrmEmployeeSkillMatrix;

implementation

{$R *.dfm}

uses udmShopStaffing, ufrmAddEmployee, uGridOperations;

procedure TfrmEmployeeSkillMatrix.acAddExecute(Sender: TObject);
var
  frmAddEmployee: TfrmAddEmployee;
begin
  if datSkills.State in [dsInsert,dsEdit] then datSkills.Post;
  if datSkills.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveSkills;
    end
    else
    begin
      datSkills.Cancel;
      datSkills.CancelUpdates;
    end;
  end;

  frmAddEmployee := TfrmAddEmployee.Create(Self);
  try
    frmAddEmployee.ShowModal;
  finally
    frmAddEmployee.Release;
    datSkills.Close;
    datSkills.Open();
  end;
end;

procedure TfrmEmployeeSkillMatrix.acCancelExecute(Sender: TObject);
begin
  datSkills.Cancel;
  datSkills.CancelUpdates;
  datSkills.Close;
  datSkills.Open;
end;

procedure TfrmEmployeeSkillMatrix.acSaveExecute(Sender: TObject);
begin
  if datSkills.State in [dsInsert, dsEdit] then datSkills.Post;
  SaveSkills;
  datSkills.Close;
  datSkills.Open;
end;

procedure TfrmEmployeeSkillMatrix.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datSkills.Active and ((datSkills.State in [dsInsert,dsEdit]) or (datSkills.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acAdd.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmployeeSkillMatrix.btnResetGridClick(Sender: TObject);
begin
  tvSkills.DataController.Groups.FullExpand;
end;

procedure TfrmEmployeeSkillMatrix.datSkillsAfterOpen(DataSet: TDataSet);
begin
  tvSkills.DataController.Groups.FullExpand;
end;

procedure TfrmEmployeeSkillMatrix.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datSkills.State in [dsInsert,dsEdit] then datSkills.Post;
  if datSkills.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveSkills;
    end;
  end;
end;

procedure TfrmEmployeeSkillMatrix.FormShow(Sender: TObject);
begin
  datSkills.Close;
  datSkills.Open();

  SaveGridToRegistry(tvSkills);
end;

procedure TfrmEmployeeSkillMatrix.SaveSkills;
var
  iEmployeeID: integer;
  sCrossDepartment: String;
  I: Integer;
begin
  datCrossTrained.Close;
  datCrossTrained.Open;
  datSkills.DisableControls;
  while not datSkills.eof do
  begin
    iEmployeeID := datSkills.FieldByName('EmployeeID').AsInteger;
    for I := 3 to datSkills.FieldCount - 1 do
    begin
      sCrossDepartment := datSkills.Fields[i].FieldName;
      if Length(sCrossDepartment) > 0 then
      begin
        if datCrossTrained.Locate('EmployeeID;CrossDepartment',VarArrayOf([iEmployeeID, sCrossDepartment]),[]) then
        begin
          datCrossTrained.Edit;
          if datSkills.Fields[i].Value = '1' then datCrossTrained.FieldByName('CrossTrained').AsBoolean := True
          else
          if datSkills.Fields[i].Value = '0' then datCrossTrained.FieldByName('CrossTrained').AsBoolean := False
          else
          datCrossTrained.FieldByName('CrossTrained').Clear;
          datCrossTrained.Post;
        end
        else
        begin
          if Length(VarToStr(datSkills.Fields[i].Value)) > 0 then
          begin
            datCrossTrained.Insert;
            datCrossTrained.FieldByName('EmployeeID').AsInteger := iEmployeeID;
            datCrossTrained.FieldByName('CrossDepartment').AsString := sCrossDepartment;
            if datSkills.Fields[i].Value = '1' then datCrossTrained.FieldByName('CrossTrained').AsBoolean := True
            else
            if datSkills.Fields[i].Value = '0' then datCrossTrained.FieldByName('CrossTrained').AsBoolean := False
            else
            datCrossTrained.FieldByName('CrossTrained').Clear;
            datCrossTrained.Post;
          end;
        end;
      end;
    end;
    datSkills.Next;
  end;
  // Iterate Columns and Rows
  datSkills.EnableControls;
end;

procedure TfrmEmployeeSkillMatrix.tvSkillsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmEmployeeSkillMatrix.tvSkillsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvSkillsEmployeeID) or
      (AItem = tvSkillsFullName) or
       (AItem = tvSkillsHomeDept) then
  begin
    AAllow := False;
  end;
end;

end.
