unit ufrmProductMeasure;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxDBEdit, cxLabel, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList, JvExControls,
  JvLabel, JvDBControls, cxDBLabel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.UITypes, dxUIAClasses;

type
  TfrmProductMeasure = class(TForm)
    datAppliance: TADODataSet;
    dsMeasure: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    btnSilver: TToolButton;
    ToolButton4: TToolButton;
    btnGold: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlProductLine: TJvCaptionPanel;
    Label5: TLabel;
    edtRequestDate: TcxDBDateEdit;
    cxLabel37: TcxLabel;
    edtRequestBy: TcxDBTextEdit;
    Label6: TLabel;
    edtScheduleDate: TcxDBDateEdit;
    cxLabel38: TcxLabel;
    edtScheduleBy: TcxDBTextEdit;
    Label7: TLabel;
    edtMeasuredDate: TcxDBDateEdit;
    cxLabel39: TcxLabel;
    edtMeasuredBy: TcxDBTextEdit;
    Label8: TLabel;
    edtCompleteDate: TcxDBDateEdit;
    cxLabel40: TcxLabel;
    edtCompleteBy: TcxDBTextEdit;
    btnIssues: TButton;
    datCounterTop: TADODataSet;
    datFloor: TADODataSet;
    datTile: TADODataSet;
    datWood: TADODataSet;
    datCarpet: TADODataSet;
    datWindow: TADODataSet;
    datDesign: TADODataSet;
    qryTotalIssues: TADODataSet;
    Label1: TLabel;
    edtMeasureIssuesEnteredDate: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    edtMeasureIssuesEnteredBy: TcxDBTextEdit;
    qrySalesOperations: TADODataSet;
    Label2: TLabel;
    edtMeasureFinalizedDate: TcxDBDateEdit;
    cxLabel2: TcxLabel;
    edtMeasureFinalizedBy: TcxDBTextEdit;
    qryAllowMeasure: TADODataSet;
    procedure edtRequestDatePropertiesChange(Sender: TObject);
    procedure edtScheduleDatePropertiesChange(Sender: TObject);
    procedure edtMeasuredDatePropertiesChange(Sender: TObject);
    procedure edtCompleteDatePropertiesChange(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnIssuesClick(Sender: TObject);
    procedure edtMeasureIssuesEnteredDatePropertiesChange(Sender: TObject);
    procedure edtMeasureFinalizedDatePropertiesChange(Sender: TObject);
    procedure btnGoldClick(Sender: TObject);
  private
    FProductID: integer;
    FProductLineID: integer;
    FUserID: String;
    FJobID: integer;
    FIsSales, FIsOPerations: boolean;
    { Private declarations }
    procedure GetMeasure(const aProductID: integer);
    procedure UpdateButtonCount(const aProductID, aProductLineID: integer);
    procedure SetSalesOperations;
    procedure LockDown;
    function AllowMeasure(const aUserID: String): boolean;
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProductID: integer read FProductID write FProductID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductMeasure: TfrmProductMeasure;

implementation

{$R *.dfm}

uses udmProductLines, ugasBinder, ufrmProductMeasureIssuesDEF;

{ TForm2 }

procedure TfrmProductMeasure.acCancelExecute(Sender: TObject);
begin
  dsMeasure.DataSet.Cancel;
end;

procedure TfrmProductMeasure.acSaveExecute(Sender: TObject);
begin
  if dsMeasure.DataSet.State in [dsInsert, dsEdit] then dsMeasure.DataSet.Post;
end;

procedure TfrmProductMeasure.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (dsMeasure.DataSet.Active) and (dsMeasure.DataSet.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;

  btnIssues.Enabled := not(dsMeasure.DataSet.FieldByName('MeasuredDate').IsNull);
end;

function TfrmProductMeasure.AllowMeasure(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowMeasure.Close;
  qryAllowMeasure.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowMeasure.Open;
  if qryAllowMeasure.RecordCount = 1 then
  begin
    Result := qryAllowMeasure.FieldByName('AllowMeasure').AsBoolean;
  end;
  qryAllowMeasure.Close;
end;

procedure TfrmProductMeasure.btnGoldClick(Sender: TObject);
begin
  edtRequestDate.Enabled := btnGold.Down;
  edtScheduleDate.Enabled := btnGold.Down;
  edtMeasuredDate.Enabled := btnGold.Down;
  edtMeasureIssuesEnteredDate.Enabled := btnGold.Down;
  edtCompleteDate.Enabled := btnGold.Down;
  edtMeasureFinalizedDate.Enabled := btnGold.Down;
end;

procedure TfrmProductMeasure.btnIssuesClick(Sender: TObject);
var
  frmProductMeasureIssuesDEF: TfrmProductMeasureIssuesDEF;
begin
  inherited;
  if dsMeasure.DataSet.State in [dsInsert, dsEdit] then dsMeasure.DataSet.Post;
  frmProductMeasureIssuesDEF := TfrmProductMeasureIssuesDEF.Create(Self);
  try
    frmProductMeasureIssuesDEF.JobID := FJobID;
    frmProductMeasureIssuesDEF.ProductID := FProductID;
    frmProductMeasureIssuesDEF.ProductLineID := FProductLineID;
    frmProductMeasureIssuesDEF.UserID := FUserID;
    frmProductMeasureIssuesDEF.ShowModal;
  finally
    frmProductMeasureIssuesDEF.Release;
    UpdateButtonCount(FproductID, FProductLineID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductMeasure.edtCompleteDatePropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureCompleteBy').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureCompleteDate').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureCompleteBy').AsString := FUserID;
//      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureCompleteDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductMeasure.edtMeasuredDatePropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasuredBy').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasuredDate').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasuredBy').AsString := FUserID;
//      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasuredDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductMeasure.edtMeasureFinalizedDatePropertiesChange(
  Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureFinalizedBy').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureFinalizedDate').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureFinalizedBy').AsString := FUserID;
//      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureCompleteDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductMeasure.edtMeasureIssuesEnteredDatePropertiesChange(
  Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureIssuesEnteredBy').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureIssuesEnteredDate').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureIssuesEnteredBy').AsString := FUserID;
//      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureRequestDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductMeasure.edtRequestDatePropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureRequestBy').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureRequestDate').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureRequestBy').AsString := FUserID;
//      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureRequestDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductMeasure.edtScheduleDatePropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureScheduleBy').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureScheduleDate').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureScheduleBy').AsString := FUserID;
//      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureScheduleDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmProductMeasure.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if dsMeasure.DataSet.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      dsMeasure.DataSet.Post
    else
      dsMeasure.DataSet.Cancel;
  end;
end;

procedure TfrmProductMeasure.FormShow(Sender: TObject);
begin
  GetMeasure(FProductID);
  UpdateButtonCount(FProductID, FProductLineID);
  SetSalesOperations;
  LockDown;
  ToolBar1.SetFocus;

  btnGold.Enabled :=  AllowMeasure(FUserID);
//    ((FUserID = 'JakeS') or (FUserID = 'MichellG') or (FUserID = 'JacquelineA') or
//      (FUserID = 'SaraE') or (UserID = 'CarolinaM') or (UserID = 'KarlyL') or (UserID = 'AMcNeil'));
end;

procedure TfrmProductMeasure.GetMeasure(const aProductID: integer);
begin
  if FProductLineID = 2 then
  begin
    datAppliance.Close;
    datAppliance.Parameters.ParamByName('ProductID').Value := aProductID;
    datAppliance.Open;
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.CaptionColor := gasBinder.styAppliance.Color;
    dsMeasure.DataSet := datAppliance
  end
  else
  if FProductLineID = 3 then
  begin
    datCounterTop.Close;
    datCounterTop.Parameters.ParamByName('ProductID').Value := aProductID;
    datCounterTop.Open;
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.CaptionColor := gasBinder.stySolidSurface.Color;
    dsMeasure.DataSet := datCounterTop
  end
  else
  if FProductLineID = 4 then
  begin
    datFloor.Close;
    datFloor.Parameters.ParamByName('ProductID').Value := aProductID;
    datFloor.Open;
    pnlProductLine.Caption := 'Flooring';
    pnlProductLine.CaptionColor := gasBinder.styFlooring.Color;
    dsMeasure.DataSet := datFloor
  end
  else
  if FProductLineID = 5 then
  begin
    datTile.Close;
    datTile.Parameters.ParamByName('ProductID').Value := aProductID;
    datTile.Open;
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.CaptionColor := gasBinder.styTile.Color;
    dsMeasure.DataSet := datTile
  end
  else
  if FProductLineID = 6 then
  begin
    datWood.Close;
    datWood.Parameters.ParamByName('ProductID').Value := aProductID;
    datWood.Open;
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.CaptionColor := gasBinder.styWood.Color;
    dsMeasure.DataSet := datWood
  end
  else
  if FProductLineID = 7 then
  begin
    datCarpet.Close;
    datCarpet.Parameters.ParamByName('ProductID').Value := aProductID;
    datCarpet.Open;
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.CaptionColor := gasBinder.styCarpet.Color;
    dsMeasure.DataSet := datCarpet
  end
  else
  if FProductLineID = 8 then
  begin
    datWindow.Close;
    datWindow.Parameters.ParamByName('ProductID').Value := aProductID;
    datWindow.Open;
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.CaptionColor := gasBinder.styWindow.Color;
    dsMeasure.DataSet := datWindow
  end
  else
  if FProductLineID = 9 then
  begin
    datDesign.Close;
    datDesign.Parameters.ParamByName('ProductID').Value := aProductID;
    datDesign.Open;
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.CaptionColor := gasBinder.styDesign.Color;
    dsMeasure.DataSet := datDesign;
  end;
end;

procedure TfrmProductMeasure.LockDown;
begin
  edtRequestDate.Enabled := FIsSales;
  edtScheduleDate.Enabled := FIsOperations;
  edtMeasuredDate.Enabled := FIsOperations;
  edtMeasureIssuesEnteredDate.Enabled := FIsOperations;
  edtCompleteDate.Enabled := FIsSales;
  edtMeasureFinalizedDate.Enabled := FIsOperations;
end;

procedure TfrmProductMeasure.SetSalesOperations;
begin
  FIsSales := False;
  FIsOperations := False;

  qrySalesOperations.Close;
  qrySalesOperations.Parameters.ParamByName('UserID').Value := FUserID;
  qrySalesOperations.Open;
  if qrySalesOperations.RecordCount = 1 then
  begin
    FIsOperations := qrySalesOperations.FieldByName('AllowOperations').AsBoolean;
    FIsSales := qrySalesOperations.FieldByName('AllowSales').AsBoolean;
  end;
end;

procedure TfrmProductMeasure.UpdateButtonCount(const aProductID, aProductLineID: integer);
begin
  qryTotalIssues.Close;
  qryTotalIssues.Parameters.ParamByName('ProductID').Value := aProductID;
  qryTotalIssues.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryTotalIssues.Open;
  if qryTotalIssues.RecordCount = 1 then
  begin
    btnIssues.Caption := 'Measure Issues ('+qryTotalIssues.FieldByName('TotalIssues').AsString+')';
  end
  else
  begin
    btnIssues.Caption := 'Measure Issues (00)';
  end;
  qryTotalIssues.Close;
end;

end.
