unit ufrmAppNotes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.AppEvnts, cxContainer,
  cxTextEdit, cxCalendar, cxMemo, cxRichEdit, cxDBRichEdit, cxCurrencyEdit,
  Vcl.StdCtrls, cxLabel, cxDBLabel, cxHyperLinkEdit, cxDBEdit,
  System.UITypes;

type
  TfrmAppNotes = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datAppNotes: TADODataSet;
    dsAppNotes: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvAppNotes: TcxGridDBTableView;
    lvAppNotes: TcxGridLevel;
    grdAppNotes: TcxGrid;
    cxDBRichEdit1: TcxDBRichEdit;
    tvAppNotesID: TcxGridDBColumn;
    tvAppNotesAppID: TcxGridDBColumn;
    tvAppNotesFormID: TcxGridDBColumn;
    tvAppNotesCreatedBy: TcxGridDBColumn;
    tvAppNotesCreatedDate: TcxGridDBColumn;
    tvAppNotesReviewedBy: TcxGridDBColumn;
    tvAppNotesReviewedDate: TcxGridDBColumn;
    Splitter1: TSplitter;
    Label1: TLabel;
    Label2: TLabel;
    cxDBLabel1: TcxDBLabel;
    cxDBLabel2: TcxDBLabel;
    Panel1: TPanel;
    Label3: TLabel;
    cxDBHyperLinkEdit1: TcxDBHyperLinkEdit;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datAppNotesNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);

  private
    FAppID: String;
    FFormID: String;
    { Private declarations }
    procedure GetAppNotesData(const aAppID, aFormID: string);
    procedure SetAppID(const Value: String);
    procedure SetFormID(const Value: String);
  public
    { Public declarations }
    property AppID: String read FAppID write SetAppID;
    property FormID: String read FFormID write SetFormID;
  end;

var
  frmAppNotes: TfrmAppNotes;

implementation

uses uGasBinder, udmAppNotes;

{$R *.dfm}

procedure TfrmAppNotes.acCancelExecute(Sender: TObject);
begin
  inherited;
  datAppNotes.Cancel;
end;

procedure TfrmAppNotes.acNewExecute(Sender: TObject);
begin
  inherited;
  if datAppNotes.State in [dsEdit, dsInsert] then datAppNotes.Post;
  datAppNotes.Insert;
end;

procedure TfrmAppNotes.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datAppNotes.State in [dsEdit, dsInsert] then datAppNotes.Post;
end;

procedure TfrmAppNotes.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datAppNotes.Active and (datAppNotes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmAppNotes.datAppNotesNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('CreatedBy').AsString := gasBinder.UserID;
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
  DataSet.FieldByName('AppID').AsString := FAppID;
  DataSet.FieldByName('FormID').AsString := FFormID;
end;

procedure TfrmAppNotes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datAppNotes.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datAppNotes.Post
    else
      datAppNotes.Cancel;
  end;
end;

procedure TfrmAppNotes.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmAppNotes.FormShow(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  if (ParamCount > 0) then
  begin
    for I := 0 to ParamCount do
    begin
      if (ContainsText(ParamStr(i),'AppID')) then
        FAppID := ReverseString(Copy(ReverseString(ParamStr(i)),1,Pos('=',ReverseString(ParamStr(i)))-1));

      if (ContainsText(ParamStr(i),'FormID')) then
        FFormID := ReverseString(Copy(ReverseString(ParamStr(i)),1,Pos('=',ReverseString(ParamStr(i)))-1));
    end;
  end;

  if (Length(FAppID) > 0) and (Length(FFormID) > 0) then
  begin
    GetAppNotesData(FAppID, FFormID);
  end;
end;

procedure TfrmAppNotes.GetAppNotesData(const aAppID, aFormID: string);
begin
  datAppNotes.Close;
  datAppNotes.Parameters.ParamByName('AppID').Value := aAppID;
  datAppNotes.Parameters.ParamByName('FormID').Value := aFormID;
  datAppNotes.Open;
  if datAppNotes.RecordCount = 0 then
  begin
    datAppNotes.Insert;
    cxDBRichEdit1.SetFocus;
  end;

end;

procedure TfrmAppNotes.SetAppID(const Value: String);
begin
  FAppID := Value;
end;

procedure TfrmAppNotes.SetFormID(const Value: String);
begin
  FFormID := Value;
end;

end.


