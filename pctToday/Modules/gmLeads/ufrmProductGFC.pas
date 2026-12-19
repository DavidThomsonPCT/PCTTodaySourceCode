unit ufrmProductGFC;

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
  FireDAC.Comp.Client, System.UITypes;

type
  TfrmProductGFC = class(TForm)
    datAppliance: TADODataSet;
    dsGFC: TDataSource;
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
    edtGFCSubmittedDate: TcxDBDateEdit;
    cxLabel37: TcxLabel;
    edtGFCSubmittedBy: TcxDBTextEdit;
    cxLabel38: TcxLabel;
    Label8: TLabel;
    edtGFCCompleteDate: TcxDBDateEdit;
    edtGFCCompleteBy: TcxDBTextEdit;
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
    edtGFCIssuesEnteredDate: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    edtGFCIssuesEnteredBy: TcxDBTextEdit;
    qrySalesOperations: TADODataSet;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnIssuesClick(Sender: TObject);
    procedure edtGFCIssuesEnteredDatePropertiesChange(Sender: TObject);
    procedure edtGFCSubmittedDatePropertiesChange(Sender: TObject);
    procedure edtGFCCompleteDatePropertiesChange(Sender: TObject);
  private
    FProductID: integer;
    FProductLineID: integer;
    FUserID: String;
    FJobID: integer;
    FIsSales, FIsOperations: Boolean;
    { Private declarations }
    procedure GetGFC(const aProductID: integer);
    procedure UpdateButtonCount(const aProductID, aProductLineID: integer);
    procedure SetSalesOperations;
    procedure LockDown;
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProductID: integer read FProductID write FProductID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductGFC: TfrmProductGFC;

implementation

{$R *.dfm}

uses udmProductLines, ugasBinder, ufrmProductGFCIssuesDEF;

{ TForm2 }

procedure TfrmProductGFC.acCancelExecute(Sender: TObject);
begin
  dsGFC.DataSet.Cancel;
end;

procedure TfrmProductGFC.acSaveExecute(Sender: TObject);
begin
  if dsGFC.DataSet.State in [dsInsert, dsEdit] then dsGFC.DataSet.Post;
end;

procedure TfrmProductGFC.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (dsGFC.DataSet.Active) and (dsGFC.DataSet.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;

  btnIssues.Enabled := not(dsGFC.DataSet.FieldByName('GFCSubmittedDate').IsNull);
end;

procedure TfrmProductGFC.btnIssuesClick(Sender: TObject);
var
  frmProductGFCIssuesDEF: TfrmProductGFCIssuesDEF;
begin
  inherited;
  if dsGFC.DataSet.State in [dsInsert, dsEdit] then dsGFC.DataSet.Post;
  frmProductGFCIssuesDEF := TfrmProductGFCIssuesDEF.Create(Self);
  try
    frmProductGFCIssuesDEF.JobID := FJobID;
    frmProductGFCIssuesDEF.ProductID := FProductID;
    frmProductGFCIssuesDEF.ProductLineID := FProductLineID;
    frmProductGFCIssuesDEF.UserID := FUserID;
    frmProductGFCIssuesDEF.ShowModal;
  finally
    frmProductGFCIssuesDEF.Release;
    UpdateButtonCount(FproductID, FProductLineID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductGFC.edtGFCCompleteDatePropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('GFCCompleteBy').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('GFCCompleteDate').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('GFCCompleteBy').AsString := FUserID;
    end;
  end;
end;

procedure TfrmProductGFC.edtGFCIssuesEnteredDatePropertiesChange(
  Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('GFCIssuesEnteredBy').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('GFCIssuesEnteredDate').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('GFCIssuesEnteredBy').AsString := FUserID;
    end;
  end;
end;

procedure TfrmProductGFC.edtGFCSubmittedDatePropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('GFCSubmittedBy').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('GFCSubmittedDate').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('GFCSubmittedBy').AsString := FUserID;
    end;
  end;
end;

procedure TfrmProductGFC.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if dsGFC.DataSet.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      dsGFC.DataSet.Post
    else
      dsGFC.DataSet.Cancel;
  end;
end;

procedure TfrmProductGFC.FormShow(Sender: TObject);
begin
  GetGFC(FProductID);
  SetSalesOperations;
  LockDown;
  UpdateButtonCount(FProductID, FProductLineID);
  ToolBar1.SetFocus;
end;

procedure TfrmProductGFC.GetGFC(const aProductID: integer);
begin
  if FProductLineID = 2 then
  begin
    datAppliance.Close;
    datAppliance.Parameters.ParamByName('ProductID').Value := aProductID;
    datAppliance.Open;
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.CaptionColor := gasBinder.styAppliance.Color;
    dsGFC.DataSet := datAppliance
  end
  else
  if FProductLineID = 3 then
  begin
    datCounterTop.Close;
    datCounterTop.Parameters.ParamByName('ProductID').Value := aProductID;
    datCounterTop.Open;
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.CaptionColor := gasBinder.stySolidSurface.Color;
    dsGFC.DataSet := datCounterTop
  end
  else
  if FProductLineID = 4 then
  begin
    datFloor.Close;
    datFloor.Parameters.ParamByName('ProductID').Value := aProductID;
    datFloor.Open;
    pnlProductLine.Caption := 'Flooring';
    pnlProductLine.CaptionColor := gasBinder.styFlooring.Color;
    dsGFC.DataSet := datFloor
  end
  else
  if FProductLineID = 5 then
  begin
    datTile.Close;
    datTile.Parameters.ParamByName('ProductID').Value := aProductID;
    datTile.Open;
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.CaptionColor := gasBinder.styTile.Color;
    dsGFC.DataSet := datTile
  end
  else
  if FProductLineID = 6 then
  begin
    datWood.Close;
    datWood.Parameters.ParamByName('ProductID').Value := aProductID;
    datWood.Open;
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.CaptionColor := gasBinder.styWood.Color;
    dsGFC.DataSet := datWood
  end
  else
  if FProductLineID = 7 then
  begin
    datCarpet.Close;
    datCarpet.Parameters.ParamByName('ProductID').Value := aProductID;
    datCarpet.Open;
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.CaptionColor := gasBinder.styCarpet.Color;
    dsGFC.DataSet := datCarpet
  end
  else
  if FProductLineID = 8 then
  begin
    datWindow.Close;
    datWindow.Parameters.ParamByName('ProductID').Value := aProductID;
    datWindow.Open;
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.CaptionColor := gasBinder.styWindow.Color;
    dsGFC.DataSet := datWindow
  end
  else
  if FProductLineID = 9 then
  begin
    datDesign.Close;
    datDesign.Parameters.ParamByName('ProductID').Value := aProductID;
    datDesign.Open;
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.CaptionColor := gasBinder.styDesign.Color;
    dsGFC.DataSet := datDesign;
  end;
end;

procedure TfrmProductGFC.LockDown;
begin
  edtGFCSubmittedDate.Enabled := FIsOperations;
  edtGFCIssuesEnteredDate.Enabled := FIsOperations;
  edtGFCCompleteDate.Enabled := FIsSales;
end;

procedure TfrmProductGFC.SetSalesOperations;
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

procedure TfrmProductGFC.UpdateButtonCount(const aProductID, aProductLineID: integer);
begin
  qryTotalIssues.Close;
  qryTotalIssues.Parameters.ParamByName('ProductID').Value := aProductID;
  qryTotalIssues.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryTotalIssues.Open;
  if qryTotalIssues.RecordCount = 1 then
  begin
    btnIssues.Caption := 'GFC Issues ('+qryTotalIssues.FieldByName('TotalIssues').AsString+')';
  end
  else
  begin
    btnIssues.Caption := 'GFC Issues (00)';
  end;
  qryTotalIssues.Close;
end;

end.
