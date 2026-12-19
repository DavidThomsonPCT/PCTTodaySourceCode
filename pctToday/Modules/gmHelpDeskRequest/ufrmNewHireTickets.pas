unit ufrmNewHireTickets;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPageSetup, PCTPrintPreview, PCTPrint,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, System.UITypes,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Datasnap.DBClient, Datasnap.Provider, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxCalendar, cxDBLookupComboBox,
  cxContainer, cxDBEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxMaskEdit, cxDropDownEdit, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmNewHireTickets = class(TForm)
    pnlToolBar: TPanel;
    Label1: TLabel;
    ToolBar1: TToolBar;
    ToolButton3: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dspHelpdesk: TDataSetProvider;
    cdsHelpdesk: TClientDataSet;
    dsHelpdesk: TDataSource;
    dsRating: TDataSource;
    dsAssignedTo: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    Label2: TLabel;
    dsNewHire: TDataSource;
    grdTickets: TcxGrid;
    tvTickets: TcxGridDBTableView;
    tvTicketsNewHireID: TcxGridDBColumn;
    tvTicketsID: TcxGridDBColumn;
    tvTicketsDescription: TcxGridDBColumn;
    tvTicketsRequestedBy: TcxGridDBColumn;
    tvTicketsRequestedDate: TcxGridDBColumn;
    tvTicketsType: TcxGridDBColumn;
    tvTicketsRating: TcxGridDBColumn;
    tvTicketsCategory: TcxGridDBColumn;
    tvTicketsLoggedInBy: TcxGridDBColumn;
    tvTicketsAssignedBy: TcxGridDBColumn;
    tvTicketsAssignedTo: TcxGridDBColumn;
    tvTicketsAssignedDate: TcxGridDBColumn;
    lvTickets: TcxGridLevel;
    edtFullName: TcxDBTextEdit;
    Label3: TLabel;
    edtTitle: TcxDBTextEdit;
    Label4: TLabel;
    edtSupervisor: TcxDBTextEdit;
    edtTargetDate: TcxDBDateEdit;
    Label5: TLabel;
    tvTicketsFakeID: TcxGridDBColumn;
    cdsHelpdeskID: TBCDField;
    cdsHelpdeskDescription: TWideStringField;
    cdsHelpdeskRequestedBy: TWideStringField;
    cdsHelpdeskRequestedDate: TDateTimeField;
    cdsHelpdeskType: TWideStringField;
    cdsHelpdeskRating: TWideStringField;
    cdsHelpdeskCategory: TWideStringField;
    cdsHelpdeskNewHireID: TIntegerField;
    cdsHelpdeskLoggedInBy: TWideStringField;
    cdsHelpdeskAssignedBy: TWideStringField;
    cdsHelpdeskAssignedTo: TWideStringField;
    cdsHelpdeskAssignedDate: TDateTimeField;
    cdsHelpdeskFakeID: TIntegerField;
    datHelpdesk: TFDQuery;
    qryRating: TFDQuery;
    qryAssignedTo: TFDQuery;
    qryNewHire: TFDQuery;
    qryCreateTickets: TFDQuery;
    procedure cdsHelpdeskNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsHelpdeskBeforeInsert(DataSet: TDataSet);
  private
    FNewHireID: integer;
    FUserID: String;
    procedure SetNewHireID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property NewHireID: integer read FNewHireID write SetNewHireID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmNewHireTickets: TfrmNewHireTickets;

implementation

{$R *.dfm}

uses udmHelpDeskRequest;

{ TfrmNewHireTickets }

procedure TfrmNewHireTickets.acCancelExecute(Sender: TObject);
begin
  if cdsHelpdesk.State in [dsEdit, dsInsert] then cdsHelpdesk.Post;
  if cdsHelpdesk.ChangeCount > 0  then cdsHelpdesk.CancelUpdates;
  Close;
end;

procedure TfrmNewHireTickets.acSaveExecute(Sender: TObject);
begin
  if cdsHelpdesk.State in [dsEdit, dsInsert] then cdsHelpdesk.Post;
  if cdsHelpdesk.ChangeCount > 0  then cdsHelpdesk.ApplyUpdates(0);
end;

procedure TfrmNewHireTickets.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    cdsHelpdesk.Active and ((cdsHelpdesk.State in [dsEdit, dsInsert]) or (cdsHelpdesk.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmNewHireTickets.cdsHelpdeskBeforeInsert(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('AssignedTo').AsString) > 0 then
    DataSet.FieldByName('AssignedDate').AsDateTime:= Now;
end;

procedure TfrmNewHireTickets.cdsHelpdeskNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('AssignedBy').AsString := FUserID;
end;

procedure TfrmNewHireTickets.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsHelpdesk.State in [dsEdit, dsInsert] then cdsHelpdesk.Post;
  if cdsHelpdesk.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
     if cdsHelpdesk.State in [dsEdit, dsInsert] then cdsHelpdesk.Post;
     if cdsHelpdesk.ChangeCount > 0  then cdsHelpdesk.ApplyUpdates(0);
    end
    else
    begin
      if cdsHelpdesk.State in [dsEdit, dsInsert] then cdsHelpdesk.Post;
      if cdsHelpdesk.ChangeCount > 0  then cdsHelpdesk.CancelUpdates;
    end;
  end;
end;

procedure TfrmNewHireTickets.FormShow(Sender: TObject);
begin
  qryRating.Close;
  qryRating.Open;

  qryAssignedTo.Close;
  qryAssignedTo.Open;

  cdsHelpdesk.Close;
  cdsHelpdesk.Open;

  qryNewHire.Close;
  qryNewHire.ParamByName('ID').AsInteger := FNewHireID;
  qryNewHire.Open;

  qryCreateTickets.Close;
  qryCreateTickets.ParamByName('ID').AsInteger := FNewHireID;
  qryCreateTickets.Open;
  while not qryCreateTickets.eof do
  begin
    cdsHelpdesk.Insert;
    cdsHelpdesk.FieldByName('Description').AsString := qryCreateTickets.FieldByName('Description').AsString;
    cdsHelpdesk.FieldByName('RequestedBy').AsString := qryCreateTickets.FieldByName('RequestedBy').AsString;
    cdsHelpdesk.FieldByName('RequestedDate').AsDateTime := qryCreateTickets.FieldByName('RequestedDate').AsDateTime;
    cdsHelpdesk.FieldByName('Type').AsString := qryCreateTickets.FieldByName('Type').AsString;
    cdsHelpdesk.FieldByName('Rating').AsString := qryCreateTickets.FieldByName('Rating').AsString;
    cdsHelpdesk.FieldByName('Category').AsString := qryCreateTickets.FieldByName('Category').AsString;
    cdsHelpdesk.FieldByName('NewHireID').AsInteger := qryCreateTickets.FieldByName('NewHireID').AsInteger;
    cdsHelpdesk.FieldByName('FakeID').AsInteger := qryCreateTickets.FieldByName('FakeID').AsInteger;
    cdsHelpdesk.Post;
    qryCreateTickets.Next;
  end;
end;

procedure TfrmNewHireTickets.SetNewHireID(const Value: integer);
begin
  FNewHireID := Value;
end;

procedure TfrmNewHireTickets.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
