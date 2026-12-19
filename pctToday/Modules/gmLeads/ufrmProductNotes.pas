unit ufrmProductNotes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxDBEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxMemo, cxImageComboBox, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ToolWin, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  cxStyles, cxClasses, System.StrUtils, System.UITypes, dxmdaset, Vcl.Grids,
  Vcl.DBGrids, System.TypInfo, System.Rtti, cxPC;

type
  TfrmProductNotes = class(TForm)
    datAppliance: TADODataSet;
    dsAppliance: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ButtonImageList: TImageList;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    datCounterTop: TADODataSet;
    dsCounterTop: TDataSource;
    datDesign: TADODataSet;
    dsDesign: TDataSource;
    datWindow: TADODataSet;
    dsWindow: TDataSource;
    styFlooring: TcxStyle;
    ToolButton1: TToolButton;
    dsFlooring: TDataSource;
    datFlooring: TADODataSet;
    datCabinets: TADODataSet;
    dsCabinets: TDataSource;
    cxPageControl1: TcxPageControl;
    tsCabinets: TcxTabSheet;
    pnlCabinets: TJvCaptionPanel;
    mCabinets: TcxDBMemo;
    tsAppliance: TcxTabSheet;
    pnlAppliance: TJvCaptionPanel;
    mAppliance: TcxDBMemo;
    tsSolidSurface: TcxTabSheet;
    pnlSolidSurface: TJvCaptionPanel;
    mSolidSurface: TcxDBMemo;
    tsFlooring: TcxTabSheet;
    pnlFlooring: TJvCaptionPanel;
    mFlooring: TcxDBMemo;
    tsDesign: TcxTabSheet;
    pnlDesignService: TJvCaptionPanel;
    mDesignService: TcxDBMemo;
    tsWindow: TcxTabSheet;
    pnlWindowCovering: TJvCaptionPanel;
    mWindowCovering: TcxDBMemo;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datCabinetsNewRecord(DataSet: TDataSet);
    procedure datApplianceNewRecord(DataSet: TDataSet);
    procedure datCounterTopNewRecord(DataSet: TDataSet);
    procedure datFlooringNewRecord(DataSet: TDataSet);
    procedure datDesignNewRecord(DataSet: TDataSet);
    procedure datWindowNewRecord(DataSet: TDataSet);
    procedure datCabinetsAfterOpen(DataSet: TDataSet);
    procedure datApplianceAfterOpen(DataSet: TDataSet);
    procedure datCounterTopAfterOpen(DataSet: TDataSet);
    procedure datFlooringAfterOpen(DataSet: TDataSet);
    procedure datDesignAfterOpen(DataSet: TDataSet);
    procedure datWindowAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FUserID: string;
    FContractorID: integer;
    procedure GetCabinetInfo(const aContractorID: integer);
    procedure GetApplianceInfo(const aContractorID: integer);
    procedure GetSolidSurfaceInfo(const aContractorID: integer);
    procedure GetFlooringInfo(const aContractorID: integer);
    procedure GetDesignServiceInfo(const aContractorID: integer);
    procedure GetWindowCoveringInfo(const aContractorID: integer);
    procedure Save;
    Procedure Cancel;
    procedure SetUserID(const Value: string);
    procedure SetContractorID(const Value: integer);
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property UserID: string read FUserID write SetUserID;
  end;

var
  frmProductNotes: TfrmProductNotes;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmProductNotes.acCancelExecute(Sender: TObject);
begin
  Cancel;
end;

procedure TfrmProductNotes.acSaveExecute(Sender: TObject);
begin
  Save;
end;

procedure TfrmProductNotes.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datCabinets.Active) and (datCabinets.State in [dsInsert, dsEdit])) or
     ((datAppliance.Active) and (datAppliance.State in [dsInsert, dsEdit])) or
      ((datCounterTop.Active) and (datCounterTop.State in [dsInsert, dsEdit])) or
       ((datDesign.Active) and (datDesign.State in [dsInsert, dsEdit])) or
        ((datWindow.Active) and (datWindow.State in [dsInsert, dsEdit])) or
         ((datFlooring.Active) and (datFlooring.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductNotes.Cancel;
begin
  if (datCabinets.State in [dsInsert, dsEdit]) then datCabinets.Cancel;
  if (datAppliance.State in [dsInsert, dsEdit]) then datAppliance.Cancel;
  if (datCounterTop.State in [dsInsert, dsEdit]) then datCounterTop.Cancel;
  if (datDesign.State in [dsInsert, dsEdit]) then datDesign.Cancel;
  if (datWindow.State in [dsInsert, dsEdit]) then datWindow.Cancel;
  if (datFlooring.State in [dsInsert, dsEdit]) then datFlooring.Cancel;
end;

procedure TfrmProductNotes.datApplianceAfterOpen(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Notes').AsString) > 0 then
    tsAppliance.Caption := 'Appliance *'
  else
    tsAppliance.Caption := 'Appliance';
end;

procedure TfrmProductNotes.datApplianceNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('ProductLine').AsString := 'Appliance';

end;

procedure TfrmProductNotes.datCabinetsAfterOpen(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Notes').AsString) > 0 then
    tsCabinets.Caption := 'Cabinets *'
  else
    tsCabinets.Caption := 'Cabinets';
end;

procedure TfrmProductNotes.datCabinetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('ProductLine').AsString := 'Cabinets';
end;

procedure TfrmProductNotes.datCounterTopAfterOpen(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Notes').AsString) > 0 then
    tsSolidSurface.Caption := 'Solid Surface *'
  else
    tsSolidSurface.Caption := 'Solid Surface';
end;

procedure TfrmProductNotes.datCounterTopNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('ProductLine').AsString := 'Solid Surface';
end;

procedure TfrmProductNotes.datDesignAfterOpen(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Notes').AsString) > 0 then
    tsDesign.Caption := 'Design Service *'
  else
    tsDesign.Caption := 'Design Service';
end;

procedure TfrmProductNotes.datDesignNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('ProductLine').AsString := 'Design Service';
end;

procedure TfrmProductNotes.datFlooringAfterOpen(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Notes').AsString) > 0 then
    tsFlooring.Caption := 'Flooring *'
  else
    tsFlooring.Caption := 'Flooring';
end;

procedure TfrmProductNotes.datFlooringNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('ProductLine').AsString := 'Flooring';
end;

procedure TfrmProductNotes.datWindowAfterOpen(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Notes').AsString) > 0 then
    tsWindow.Caption := 'Window Covering *'
  else
    tsWindow.Caption := 'Window Covering';
end;

procedure TfrmProductNotes.datWindowNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('ProductLine').AsString := 'Window Covering';
end;

procedure TfrmProductNotes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datCabinets.State in [dsInsert, dsEdit]) or
      (datAppliance.State in [dsInsert, dsEdit]) or
       (datCounterTop.State in [dsInsert, dsEdit]) or
        (datDesign.State in [dsInsert, dsEdit]) or
         (datWindow.State in [dsInsert, dsEdit]) or
          (datFlooring.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save
    else
      Cancel;
  end;
end;

procedure TfrmProductNotes.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;

  GetCabinetInfo(FContractorID);
  GetApplianceInfo(FContractorID);
  GetSolidSurfaceInfo(FContractorID);
  GetDesignServiceInfo(FContractorID);
  GetWindowCoveringInfo(FContractorID);
  GetFlooringInfo(FContractorID);

  pnlCabinets.CaptionColor := styCabinets.Color;
  pnlAppliance.CaptionColor := styAppliances.Color;
  pnlSolidSurface.CaptionColor := stySolidSurface.Color;
  pnlDesignService.CaptionColor := styDesignService.Color;
  pnlWindowCovering.CaptionColor := styWindow.Color;
  pnlFlooring.CaptionColor := styFlooring.Color;
end;

procedure TfrmProductNotes.GetApplianceInfo(const aContractorID: integer);
begin
  datAppliance.Close;
  datAppliance.Parameters.ParamByName('ContractorID').Value := aContractorID;
  datAppliance.Open;
end;

procedure TfrmProductNotes.GetDesignServiceInfo(const aContractorID: integer);
begin
  datDesign.Close;
  datDesign.Parameters.ParamByName('ContractorID').Value := aContractorID;
  datDesign.Open;
end;

procedure TfrmProductNotes.GetFlooringInfo(const aContractorID: integer);
begin
  datFlooring.Close;
  datFlooring.Parameters.ParamByName('ContractorID').Value := aContractorID;
  datFlooring.Open;
end;

procedure TfrmProductNotes.GetCabinetInfo(const aContractorID: integer);
begin
  datCabinets.Close;
  datCabinets.Parameters.ParamByName('ContractorID').Value := aContractorID;
  datCabinets.Open;
end;

procedure TfrmProductNotes.GetSolidSurfaceInfo(const aContractorID: integer);
begin
  datCounterTop.Close;
  datCounterTop.Parameters.ParamByName('ContractorID').Value := aContractorID;
  datCounterTop.Open;
end;

procedure TfrmProductNotes.GetWindowCoveringInfo(const aContractorID: integer);
begin
  datWindow.Close;
  datWindow.Parameters.ParamByName('ContractorID').Value := aContractorID;
  datWindow.Open;
end;


procedure TfrmProductNotes.Save;
begin
  if (datCabinets.State in [dsInsert, dsEdit]) then datCabinets.Post;
  if (datAppliance.State in [dsInsert, dsEdit]) then datAppliance.Post;
  if (datCounterTop.State in [dsInsert, dsEdit]) then datCounterTop.Post;
  if (datDesign.State in [dsInsert, dsEdit]) then datDesign.Post;
  if (datWindow.State in [dsInsert, dsEdit]) then datWindow.Post;
  if (datFlooring.State in [dsInsert, dsEdit]) then datFlooring.Post;
end;


procedure TfrmProductNotes.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmProductNotes.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

end.
