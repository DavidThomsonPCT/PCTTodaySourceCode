unit ufrmPurchaseOrderADJ;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxDropDownEdit,
  cxImageComboBox, cxCurrencyEdit, cxMaskEdit, cxCalendar, cxTextEdit,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList;

type
  TfrmPurchaseOrderADJ = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    qryOriginalPO: TADODataSet;
    dsOriginalPO: TDataSource;
    datAdjustmentPO: TADODataSet;
    dsAdjustmentPO: TDataSource;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    btnAdmin: TToolButton;
    pnlAdjustment: TJvCaptionPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    edtAdjAmount: TcxDBCurrencyEdit;
    edtAdjDate: TcxDBDateEdit;
    edtAdjBy: TcxDBTextEdit;
    edtAdjReason: TcxDBMemo;
    edtCostDate: TcxDBDateEdit;
    updApproveOriginalPO: TADOCommand;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datAdjustmentPONewRecord(DataSet: TDataSet);
    procedure datAdjustmentPOAfterPost(DataSet: TDataSet);
  private
    FAdjustmentPONum: integer;
    FPONum: Integer;
    FUserID: String;
    FJobID: integer;
    procedure ApproveOriginalPO();
    procedure SetAdjustmentPONum(const Value: integer);
    procedure SetJobID(const Value: integer);
    procedure SetPONum(const Value: Integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property AdjustmentPONum: integer read FAdjustmentPONum write SetAdjustmentPONum;
    property JobID: integer read FJobID write SetJobID;
    property PONum: Integer read FPONum write SetPONum;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmPurchaseOrderADJ: TfrmPurchaseOrderADJ;

implementation

{$R *.dfm}

uses udmPurchaseOrders;

procedure TfrmPurchaseOrderADJ.acCancelExecute(Sender: TObject);
begin
  datAdjustmentPO.Cancel;
end;

procedure TfrmPurchaseOrderADJ.acNewExecute(Sender: TObject);
begin
  if datAdjustmentPO.State in [dsEdit, dsInsert] then datAdjustmentPO.Post;
  datAdjustmentPO.Insert;
end;

procedure TfrmPurchaseOrderADJ.acSaveExecute(Sender: TObject);
begin
  if datAdjustmentPO.State in [dsEdit, dsInsert] then datAdjustmentPO.Post;
end;

procedure TfrmPurchaseOrderADJ.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datAdjustmentPO.Active and (datAdjustmentPO.State in [dsEdit, dsInsert]);
  acCancel.Enabled := datAdjustmentPO.Active and (datAdjustmentPO.State in [dsEdit, dsInsert]);
  acNew.Enabled := datAdjustmentPO.Active and (datAdjustmentPO.State in [dsBrowse]);
end;

procedure TfrmPurchaseOrderADJ.ApproveOriginalPO();
begin
  updApproveOriginalPO.Parameters.ParamByName('PONum').Value := FPONum;
  updApproveOriginalPO.Parameters.ParamByName('UserID').Value := FUserID;
  updApproveOriginalPO.Parameters.ParamByName('CostDate').Value := qryOriginalPO.FieldByName('ShippedDate').AsDateTime;
  updApproveOriginalPO.Execute;
end;

procedure TfrmPurchaseOrderADJ.datAdjustmentPOAfterPost(DataSet: TDataSet);
begin
  ApproveOriginalPO();
end;

procedure TfrmPurchaseOrderADJ.datAdjustmentPONewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('OriginalPO_Num').AsInteger := FPONum;
  DataSet.FieldByName('Date_Issued').AsDateTime := Now;
  DataSet.FieldByName('Issued_By').AsString := FUserID;
  DataSet.FieldByName('InstallPO').AsBoolean := qryOriginalPO.FieldByName('InstallPO').AsBoolean;
  DataSet.FieldByName('JobID').AsInteger := qryOriginalPO.FieldByName('JobID').AsInteger;
  DataSet.FieldByName('ProductLine').AsString := qryOriginalPO.FieldByName('ProductLine').AsString;
  DataSet.FieldByName('ApprovedDate').AsDateTime := Now;
  DataSet.FieldByName('ApprovedBy').AsString := FUserID;
  DataSet.FieldByName('Vendor').AsString := qryOriginalPO.FieldByName('Vendor').AsString;
  DataSet.FieldByName('VendorID').AsInteger := qryOriginalPO.FieldByName('VendorID').AsInteger;
  DataSet.FieldByName('JobNum').AsString := qryOriginalPO.FieldByName('JobNum').AsString;
  DataSet.FieldByName('Part').AsString := qryOriginalPO.FieldByName('Part').AsString;
  DataSet.FieldByName('POType').AsString := qryOriginalPO.FieldByName('POType').AsString;
end;

procedure TfrmPurchaseOrderADJ.FormShow(Sender: TObject);
begin
  qryOriginalPO.Close;
  qryOriginalPO.Parameters.ParamByName('PONum').Value := FPONum;
  qryOriginalPO.Open;

  datAdjustmentPO.Close;
  datAdjustmentPO.Parameters.ParamByName('PONum').Value := FAdjustmentPONum;
  datAdjustmentPO.Open;

  ToolBar1.SetFocus;
end;

procedure TfrmPurchaseOrderADJ.SetAdjustmentPONum(const Value: integer);
begin
  FAdjustmentPONum := Value;
end;

procedure TfrmPurchaseOrderADJ.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmPurchaseOrderADJ.SetPONum(const Value: Integer);
begin
  FPONum := Value;
end;

procedure TfrmPurchaseOrderADJ.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
