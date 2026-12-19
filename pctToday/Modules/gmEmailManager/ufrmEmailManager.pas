unit ufrmEmailManager;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.AppEvnts, cxDBLookupComboBox, System.UITypes,
  Datasnap.DBClient, Datasnap.Provider, cxButtonEdit;

type
  TfrmEmailManager = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datEmail: TADODataSet;
    dsEmail: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvEmail: TcxGridDBTableView;
    lvEmail: TcxGridLevel;
    grdEmail: TcxGrid;
    tvEmailID: TcxGridDBColumn;
    tvEmailEmailName: TcxGridDBColumn;
    tvEmailDescription: TcxGridDBColumn;
    tvEmailFormName: TcxGridDBColumn;
    tvRecipients: TcxGridDBTableView;
    lvRecipients: TcxGridLevel;
    grdRecipients: TcxGrid;
    datRecipients: TADODataSet;
    dsRecipients: TDataSource;
    tvRecipientsID: TcxGridDBColumn;
    tvRecipientsEmailName: TcxGridDBColumn;
    tvRecipientsFormName: TcxGridDBColumn;
    tvRecipientsRecipient: TcxGridDBColumn;
    qryUsers: TADODataSet;
    dsUsers: TDataSource;
    Splitter1: TSplitter;
    dspRecipients: TDataSetProvider;
    cdsRecipients: TClientDataSet;
    tvEmailRecipientCount: TcxGridDBColumn;
    tvEmailContent: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cdsRecipientsNewRecord(DataSet: TDataSet);
    procedure tvEmailContentPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);

  private
    { Private declarations }
    procedure GetData;
    procedure Save;
  public
    { Public declarations }
  end;

var
  frmEmailManager: TfrmEmailManager;

implementation

uses uGasBinder, udmEmailManager, ufrmEmailContent;

{$R *.dfm}

procedure TfrmEmailManager.acCancelExecute(Sender: TObject);
begin
  inherited;
  datEmail.Cancel;
  cdsRecipients.CancelUpdates;
end;

procedure TfrmEmailManager.acNewExecute(Sender: TObject);
begin
  inherited;
  if datEmail.State in [dsEdit, dsInsert] then datEmail.Post;
  datEmail.Insert;
end;

procedure TfrmEmailManager.acSaveExecute(Sender: TObject);
begin
  inherited;
  Save;
end;

procedure TfrmEmailManager.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (datEmail.Active and (datEmail.State in [dsEdit, dsInsert])) or
    (cdsRecipients.Active and
      ((cdsRecipients.State in [dsEdit, dsInsert])) or (cdsRecipients.ChangeCount > 0));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmailManager.cdsRecipientsNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('EmailName').AsString := datEmail.FieldByName('EmailName').AsString;
  DataSet.FieldByName('FormName').AsString := datEmail.FieldByName('FormName').AsString;
end;

procedure TfrmEmailManager.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (datEmail.State in [dsEdit, dsinsert]) or
      ((cdsRecipients.State in [dsEdit, dsinsert]) or (cdsRecipients.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      Save;
    end
    else
    begin
      datEmail.Cancel;
      datRecipients.CancelUpdates;
    end;
  end;
end;

procedure TfrmEmailManager.FormCreate(Sender: TObject);
begin
  FormRev := '0.0f';
  inherited;
end;

procedure TfrmEmailManager.FormShow(Sender: TObject);
begin
  inherited;
  qryUsers.Close;
  qryUsers.Open;
  GetData;
end;

procedure TfrmEmailManager.GetData;
begin
  datEmail.Close;
  datEmail.Open;

  cdsRecipients.Close;
  cdsRecipients.Open;
end;

procedure TfrmEmailManager.Save;
begin
  if datEmail.State in [dsEdit, dsInsert] then datEmail.Post;

  if (cdsRecipients.State in [dsEdit, dsInsert]) then cdsRecipients.Post;
  if (cdsRecipients.ChangeCount > 0) then cdsRecipients.ApplyUpdates(0);
  GetData;
end;

procedure TfrmEmailManager.tvEmailContentPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  iRecordID: integer;
  frmEmailContent: TfrmEmailContent;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  Save;

  iRecordID := tvEmail.Controller.SelectedRecords[0].RecordIndex;

  frmEmailContent := TfrmEmailContent.Create(self);
  try
    frmEmailContent.ID := StrToIntDef(VarToStr(tvEmail.DataController.GetValue(iRecordID, tvEmailID.Index)),0);
    frmEmailContent.ShowModal;
  finally
    frmEmailContent.Release;
  end;
  Screen.Cursor := crDefault;
end;

end.


