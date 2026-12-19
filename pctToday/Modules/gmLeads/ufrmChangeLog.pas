unit ufrmChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, ADODB, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxCalendar, cxMaskEdit,
  cxCurrencyEdit, cxDropDownEdit, cxButtonEdit, StdCtrls, ComCtrls,
  ImgList, ToolWin, cxTextEdit, cxImageComboBox, cxMemo, JvComponent,
  JvComputerInfoEx, JvComponentBase, dxSkinsCore, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations;

type
  TfrmChangeLog = class(TForm)
    ADOConnection1: TADOConnection;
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
    GroupBox1: TGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1datelogged: TcxGridDBColumn;
    cxGrid1DBTableView1userlogged: TcxGridDBColumn;
    cxGrid1DBTableView1changeto: TcxGridDBColumn;
    cxGrid1DBTableView1Contact: TcxGridDBColumn;
    cxGrid1DBTableView1why: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    GroupBox2: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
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
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    PostBtn: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    JvComputerInfoEx1: TJvComputerInfoEx;
    procedure cxGrid1DBTableView1changetoPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cxGrid1DBTableView1ContactPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cxGrid1DBTableView1whyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cxGrid1DBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ADOQuery1AfterInsert(DataSet: TDataSet);
    procedure ADOQuery1AfterPost(DataSet: TDataSet);
    procedure PostBtnClick(Sender: TObject);
    procedure ADOQuery1BeforePost(DataSet: TDataSet);
    procedure ToolButton4Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    JobNum: String;
    Part: String;
    Fielda: String;
    MainField: String;
    LastChange: Variant;
    FromForm: String;
    Flag: String;
    PostBtnClicked : boolean;
  end;

var
  frmChangeLog: TfrmChangeLog;

implementation

uses
  ufrmContractorHistory, ufrmFollowUp, udmLeads;

{$R *.dfm}

procedure TfrmChangeLog.cxGrid1DBTableView1changetoPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  Error := true;
end;

procedure TfrmChangeLog.cxGrid1DBTableView1ContactPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  Error := true;
end;

procedure TfrmChangeLog.cxGrid1DBTableView1whyPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  Error := true;
end;

procedure TfrmChangeLog.cxGrid1DBTableView1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if cxGrid1DBTableView1.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
end;


procedure TfrmChangeLog.ADOQuery1AfterInsert(DataSet: TDataSet);
begin
  DataSet.Edit;
  DataSet.FieldValues['fielda'] := Fielda;
  DataSet.FieldValues['datelogged'] := Now();
  DataSet.FieldValues['userlogged'] := JvComputerInfoEx1.Identification.LocalUserName;
  if Part = '' then
    DataSet.FieldValues['JobID'] := JobNum
  else
    DataSet.FieldValues['JobID'] := JobNum + '-' + Part;
  PostBtn.Enabled := true;
end;

procedure TfrmChangeLog.ADOQuery1AfterPost(DataSet: TDataSet);
begin
//    ADOConnection1.Execute('UPDATE PCJobData SET ' + MainField + ' = ''' + VarToStr(DataSet.FieldValues['changeto']) + ''' WHERE JobNum = ''' + JobNum + ''' AND Part = ''' + Part + '''');
 {if FromForm = 'Form1' then
  begin
    Form1.ADOTableSummary.Edit;
    Form1.ADOTableSummary.FieldValues[MainField] := DataSet.FieldValues['changeto'];
    Form1.ADOTableSummary.Post();
  end
  else if FromForm = 'Form3' then
  begin
    Form1.ADOTable3.Edit;
    Form1.ADOTable3.FieldValues[MainField] := DataSet.FieldValues['changeto'];
    Form1.ADOTable3.Post();
  end
  else
  begin
    if Flag = 1 then
    begin
      Form1.ADOTableSummary.Edit;
      Form1.ADOTableSummary.FieldValues[MainField] := DataSet.FieldValues['changeto'];
      Form1.ADOTableSummary.Post();
    End
    else if Flag = 2 then
    begin
      Form1.ADOTable2.Edit;
      Form1.ADOTable2.FieldValues[MainField] := DataSet.FieldValues['changeto'];
      Form1.ADOTable2.Post();
    End;
  end;}

  {if Flag = 'Summary' then begin
    frmMain.ADOTableSummary.Edit;
    frmMain.ADOTableSummary.FieldValues[MainField] := DataSet.FieldValues['changeto'];
    frmMain.ADOTableSummary.Post();
  End
  else if Flag = 'SalesLog' then begin
    frmMain.ADOTableSalesLog.Edit;
    frmMain.ADOTableSalesLog.FieldValues[MainField] := DataSet.FieldValues['changeto'];
    frmMain.ADOTableSalesLog.Post();
  End
  else if Flag = 'ScheduleLog' then begin
    frmMain.ADOTableScheduleLog.Edit;
    frmMain.ADOTableScheduleLog.FieldValues[MainField] := DataSet.FieldValues['changeto'];
    frmMain.ADOTableScheduleLog.Post();
  end
  else if Flag = 'BidLog' then begin
    frmMain.ADOQueryBidLog.Edit;
    frmMain.ADOQueryBidLog.FieldValues[MainField] := DataSet.FieldValues['changeto'];
    frmMain.ADOQueryBidLog.Post();
  end else if Flag = 'PDBidLog' then begin
    with frmMain.qryPDBidLog do begin
      Edit;
      FieldValues['nextfollowupdate']:= DataSet.FieldValues['changeto'];
      Post;
    end;    // with
  end;  }
  {with frmContractorHistory.qryContractorHistory do begin
    Edit;
    FieldValues['nextfollowupdate']:= DataSet.FieldValues['changeto'];
    Post;
  end;    // with}
  if Flag = 'Follow-Up' then begin
    with dmLeads.qryDataEntryView do begin
      Edit;
      FieldValues[MainField]:= DataSet.FieldValues['changeto'];
      Post;
    end;    // with
  end
end;

procedure TfrmChangeLog.PostBtnClick(Sender: TObject);
begin
  PostBtnClicked := true;
  ADOQuery1.Post;
  PostBtnClicked := false;
  PostBtn.Enabled := false;
end;

procedure TfrmChangeLog.ADOQuery1BeforePost(DataSet: TDataSet);
begin
  if PostBtnClicked = false then
    Abort;
end;

procedure TfrmChangeLog.ToolButton4Click(Sender: TObject);
begin
   Close;
end;

procedure TfrmChangeLog.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Answer : integer;
begin
  if PostBtn.Enabled = true then
  begin
     Answer:= Messagebox(0,'Do you want to post the new record?','Change Log', MB_YESNO +MB_ICONWARNING+MB_TASKMODAL			 );
     if Answer = IDYES then
     begin
        PostBtnClicked := true;
        ADOQuery1.Post;
        PostBtnClicked := false;
        PostBtn.Enabled := false;
        Close;
    end
    else
        Close;
   end;

end;

procedure TfrmChangeLog.FormShow(Sender: TObject);
begin
  PostBtnClicked := false;
  PostBtn.Enabled := false;
end;

procedure TfrmChangeLog.FormResize(Sender: TObject);
begin
  cxGrid1DBTableView1why.Width := Width - 336;
  cxGridDBwhy.Width := Width - 336;
end;

end.
