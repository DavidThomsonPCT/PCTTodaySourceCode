unit ufrmSiteReadyHistory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, ADODB, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxCalendar, cxMaskEdit,
  cxCurrencyEdit, cxDropDownEdit, cxButtonEdit, StdCtrls, ComCtrls,
  ImgList, ToolWin, cxTextEdit, cxImageComboBox, cxMemo, dxSkinsCore,
  dxSkinscxPCPainter, cxDBLookupComboBox, ugasBinder, upctSecureForm, strUtils,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.ImageList,
  dxScrollbarAnnotations;

type
  TfrmSiteReadyHistory = class(TpctSecureForm)
    ADOQuery1: TADOQuery;
    DataSource1: TDataSource;
    ADOQuery1ID: TBCDField;
    ADOQuery1fielda: TWideStringField;
    ADOQuery1JobID: TWideStringField;
    ADOQuery1datelogged: TDateTimeField;
    ADOQuery1userlogged: TWideStringField;
    ADOQuery1chagefrom: TWideStringField;
    ADOQuery1Contact: TWideStringField;
    ADOQuery1why: TWideStringField;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    ADOQuery1changeto: TDateTimeField;
    gbSiteReady: TGroupBox;
    cxGrid1: TcxGrid;
    gvSiteReady: TcxGridDBTableView;
    gvSiteReadydatelogged: TcxGridDBColumn;
    gvSiteReadyuserlogged: TcxGridDBColumn;
    gvSiteReadyContact: TcxGridDBColumn;
    gvSiteReadywhy: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    gbCommittedDelivery: TGroupBox;
    cxGrid2: TcxGrid;
    gvCommittedDelivery: TcxGridDBTableView;
    cxGridDBDateLogged: TcxGridDBColumn;
    cxGridDBUser: TcxGridDBColumn;
    cxGridDBChangeTo: TcxGridDBColumn;
    cxGridDBContact: TcxGridDBColumn;
    cxGridDBWhy: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    ADOQuery2: TADOQuery;
    BCDField1: TBCDField;
    WideStringField1: TWideStringField;
    WideStringField2: TWideStringField;
    DateTimeField1: TDateTimeField;
    WideStringField3: TWideStringField;
    WideStringField4: TWideStringField;
    WideStringField5: TWideStringField;
    WideStringField6: TWideStringField;
    DateTimeField2: TDateTimeField;
    DataSource2: TDataSource;
    cxStyle2: TcxStyle;
    ToolBar1: TToolBar;
    ImageList2: TImageList;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    PostBtn: TToolButton;
    btnCancel: TToolButton;
    ToolButton5: TToolButton;
    dsStatusList: TDataSource;
    tblStatusList: TADOTable;
    dbMPCS: TADOConnection;
    ADOQuery1wonum: TWideStringField;
    ADOQuery1StatusID: TIntegerField;
    gvSiteReadyStatusID: TcxGridDBColumn;
    styRequiredField: TcxStyle;
    gvSiteReadychangeto: TcxGridDBColumn;
    procedure cxGrid1DBTableView1changetoPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cxGrid1DBTableView1ContactPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cxGrid1DBTableView1whyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvSiteReadyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ADOQuery1AfterInsert(DataSet: TDataSet);
    procedure ADOQuery1AfterPost(DataSet: TDataSet);
    procedure PostBtnClick(Sender: TObject);
    procedure ADOQuery1BeforePost(DataSet: TDataSet);
    procedure btnCancelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormCreate(Sender: TObject);

  private
    { Private declarations }
    qryPost: TADOQuery;
    procedure SetDBConnections;
  public
    { Public declarations }
    sJobID: String;
    JobNum: String;
    Part: String;
    JobNumFull: String;
    Fielda: String;
    MainField: String;
    FromForm: String;
    Flag: String; { TODO -cResearch : see if this is used across projects }
    PostBtnClicked : boolean;
    sJobName: String;
    sContractorName: String;
    dtNewDateOut: TDateTime;
    dtLastChangeDate: TDateTime;
  end;

var
  frmSiteReadyHistory: TfrmSiteReadyHistory;
  
implementation
uses udmGasBinder;
{$R *.dfm}

// create form
procedure TfrmSiteReadyHistory.FormCreate(Sender: TObject);
begin
  AppLog.Msg := '  ENTER frmSiteReadyHistory.FormCreate';
  FormRev := '1.1a';

  inherited;
  qryPost := TADOQuery.Create(nil);
  dtNewDateOut := 0;

  SetDBConnections;
  AppLog.Msg := '  EXIT frmSiteReadyHistory.FormCreate';
end;

// show form
procedure TfrmSiteReadyHistory.FormShow(Sender: TObject);
var sql1,sql2: String;
begin
  AppLog.Msg := '  ENTER frmSiteReadyHistory.FormShow';
  inherited;
  PostBtnClicked  := false;
  PostBtn.Enabled := false;

  //open resource tables and query
  tblStatusList.Open;
  if Part = '' then
    JobnumFull := JobNum
  //query for part also
  else
    JobnumFull := Jobnum + '-' + Part;

  sql2 := 'SELECT * FROM ChangeLog WHERE fielda = ''Commit'' AND jobid = ''' + JobNumFull + '''';
  Sql1 := 'SELECT * FROM ChangeLog WHERE fielda = ''Ready''  AND jobid = ''' + JobNumFull + '''' ;

  ADOQuery1.Close;
  ADOQuery1.SQL.Clear;
  ADOQuery1.SQL.Add(Sql1);
  ADOQuery1.Open;
  ADOQuery2.Close;
  ADOQuery2.SQL.Clear;
  ADOQuery2.SQL.Add(sql2);
  ADOQuery2.Open;
  Caption := 'Change Log for Job# ' + JobNumFull;
  AppLog.Msg := '  EXIT frmSiteReadyHistory.FormShow';
end;

// set data connection to proper server
procedure TfrmSiteReadyHistory.SetDBConnections;
var
  sFirst,
  sSecond,
  sServer,sSrvr,
  sNewSvr,strDBServer,
  sConnStr: String;
  I: Integer;
begin
  AppLog.Msg := '  ENTER TfrmSiteReadyHistory.SetDBConnections';

  // Default server is PCTSQL1\PCTSQL1... set in component.  Check here to see if
  // a different server was specified on the commandline
  with dbMPCS do begin
    I := Length(ConnectionString);
    sServer := Copy(sServer,1,Pos(';',sServer)-1);
//    sServer := MidStr(ConnectionString,Pos('Data Source=',ConnectionString) + 12, I -(Pos('Data Source=',ConnectionString) + 11));
  end;

  if Pos(';', sServer) > 0 then
    sServer := LeftStr(sServer, Pos(';', sServer) - 1);
  strDBServer := dmGASBinder.GetAppParamValue('dbSERVER');
  if UpperCase(strDBServer) <> '' then begin //do we have a server value?
    for I := 0 to ComponentCount - 1 do begin
      if Components[I] is TADOConnection then begin
        with TADOConnection(Components[I]) do begin
          AppLog.Msg := '    Changing connection for ' + Name;
          Close;
          Connected  := False;
          Applog.Msg := '      Original ConnectionString = ' + ConnectionString;
          sConnStr   := ConnectionString;
          sFirst     := LeftStr(sConnStr,Pos(sServer,sConnStr) - 1);
          sSecond    := RightStr(sConnStr,Length(sConnStr) - Pos(sServer,sConnStr) - Length(sServer) + 1);
          sNewSvr    := sFirst + strDBServer + sSecond;
          ConnectionString := sNewSvr; //sFirst + strDBServer + sSecond;
          Applog.Msg := '      New ConnectionString = ' + ConnectionString;
        end;
      end;
    end;
  end;

  sServer := strDBServer;
  AppLog.msg := '    DB Server set to:' + sServer;
  AppLog.Msg := '  EXIT TfrmSiteReadyHistory.SetDBSetDBConnections';
end;

// changeTo validation
procedure TfrmSiteReadyHistory.cxGrid1DBTableView1changetoPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  Error := true;
end;

// contact validation
procedure TfrmSiteReadyHistory.cxGrid1DBTableView1ContactPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  Error := true;
end;

// comment validation
procedure TfrmSiteReadyHistory.cxGrid1DBTableView1whyPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  Error := true;
end;

// Allow edits?
procedure TfrmSiteReadyHistory.gvSiteReadyEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
end;

// assignments after insert
procedure TfrmSiteReadyHistory.ADOQuery1AfterInsert(DataSet: TDataSet);
begin
  inherited;
  DataSet.Edit;
  DataSet.FieldValues['fielda']     := Fielda;
  DataSet.FieldValues['datelogged'] := Now;
  DataSet.FieldValues['chagefrom']  := dtLastChangeDate;
  DataSet.FieldValues['userlogged'] := gasBinder.UserID;

  DataSet.FieldValues['JobID'] := JobNumFull;
  PostBtn.Enabled := true;
end;

// assignments before post
procedure TfrmSiteReadyHistory.ADOQuery1BeforePost(DataSet: TDataSet);
begin
  inherited;

  if PostBtnClicked = false then
    Abort;
end;

// assignments after post
procedure TfrmSiteReadyHistory.ADOQuery1AfterPost(DataSet: TDataSet);
begin
  inherited;
  dtNewDateOut := qryPost.FieldValues['ChangeTo'];
end;

// post edits
procedure TfrmSiteReadyHistory.PostBtnClick(Sender: TObject);
var sErr: String;
begin
  inherited;
  PostBtnClicked := true;
  SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);

  // set appropriate query to use
  if UpperCase(FieldA) = 'READY' then
    qryPost := ADOQuery1
  else
    qryPost := ADOQuery2;

  // validate required data
  with qryPost do begin
    if FieldByName('Changeto').AsString = '' then
      sErr := 'Changed To, ';
    // status is only in site ready gridview
    if UpperCase(Fielda) = 'READY' then
       if FieldByName('StatusID').AsString = '' then
         sErr := sErr + 'StatusID, ';
    if FieldByName('Contact').AsString = '' then
      sErr := sErr + 'Contact, ';
    if FieldByName('Why').AsString = '' then
      sErr := sErr + 'Comments';

    // show any validation errors to user
    if sErr <> '' then begin
      MessageDlg('The following fields are required:'+#13+#10+sErr, mtWarning, [mbOK], 0);
    end
    // no error, then post record
    else if (state = dsEdit) or (state = dsInsert) then begin
      Post;
      PostBtnClicked  := false;
      PostBtn.Enabled := false;
    end;
  end;    // with
end;

// cancel edits
procedure TfrmSiteReadyHistory.btnCancelClick(Sender: TObject);
begin
  inherited;
  PostBtn.Enabled := False;
//  Close;
end;

// close form
procedure TfrmSiteReadyHistory.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Answer : integer;
begin
  inherited;
  if PostBtn.Enabled = true then begin
    Answer:= Messagebox(0,'Do you want to post the new record?','Change Log', MB_YESNO +MB_ICONWARNING+MB_TASKMODAL			 );
    if Answer = IDYES then begin
      PostBtnClicked  := true;
      ADOQuery1.Post;
      PostBtnClicked  := false;
      PostBtn.Enabled := false;
    end;
  end;
  FreeAndNil(qryPost);
  Action := caHide;  // so can retrieve new value, free/nil on calling form.
end;

// resize screen
procedure TfrmSiteReadyHistory.FormResize(Sender: TObject);
begin
  Inherited;
  gvSiteReadywhy.Width := Self.Width - 336;
  cxGridDBwhy.Width    := Self.Width - 336;
end;

end.
