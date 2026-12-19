unit ufrmSampleProcessing;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.Menus, JvMenus, JvComponentBase, JvSystemPopup, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  Vcl.Buttons, cxDropDownEdit, cxDBEdit, cxLabel, cxTextEdit, cxMaskEdit,
  cxCalendar, Vcl.DBCtrls, Data.DB, Data.Win.ADODB, System.Actions, Vcl.ActnList,
  dxUIAClasses;

type
  TfrmSampleProcessing = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    rgPrelimSample: TDBRadioGroup;
    gbPrelimSampleInfo: TGroupBox;
    Label28: TLabel;
    Label13: TLabel;
    Label11: TLabel;
    Label38: TLabel;
    dbPrelimRequested: TcxDBDateEdit;
    dbPrelimApproved: TcxDBDateEdit;
    dbETA: TcxDBDateEdit;
    dbMfgSprayOutBoard: TcxDBDateEdit;
    rgDoorSample: TDBRadioGroup;
    gbDoorSampleInfo: TGroupBox;
    Label12: TLabel;
    Label16: TLabel;
    Label30: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label37: TLabel;
    dbDoorApproved: TcxDBDateEdit;
    dbDoorReceived: TcxDBDateEdit;
    dbDoorOrdered: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    edSampleJobNum: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cbSamplePart: TcxDBComboBox;
    dbDoorETA: TcxDBDateEdit;
    dbSentToMfg: TcxDBDateEdit;
    dbMfgSprayOutDoor: TcxDBDateEdit;
    BitBtn1: TBitBtn;
    dsFinish: TDataSource;
    qryFinish: TADOQuery;
    qrySampleJob: TADOQuery;
    dsSampleJob: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure ToggleSamplePanels;
    procedure rgPrelimSampleChange(Sender: TObject);
    procedure rgDoorSampleChange(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sCCID, sJobID, sSampleJobID : string;
  end;

var
  frmSampleProcessing: TfrmSampleProcessing;

implementation
uses udmCustomFinishes, ufrmSampleRequest;

{$R *.dfm}

procedure TfrmSampleProcessing.acCancelExecute(Sender: TObject);
begin
  qryFinish.Cancel;
end;

procedure TfrmSampleProcessing.acSaveExecute(Sender: TObject);
begin
  qryFinish.Post;
end;

procedure TfrmSampleProcessing.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (qryFinish.Active)  then
    begin
      acSave.Enabled := (qryFinish.State in [dsEdit, dsInsert]) ;
      acCancel.Enabled := (qryFinish.State in [dsEdit, dsInsert]);
    end;
end;

procedure TfrmSampleProcessing.BitBtn1Click(Sender: TObject);
begin
  //inherited;

  Screen.Cursor := crHourGlass;

  try
    if frmSampleRequest = nil then
      Application.CreateForm(TfrmSampleRequest, frmSampleRequest);

    with frmSampleRequest do begin

      if sSampleJobID <> '' then iJobID := StrToInt(sSampleJobID);


//      if self.qryApproval.FieldByName('SampleJobID').AsString <> '' then iJobID :=  self.qryApproval.FieldByName('SampleJobID').AsInteger;
      if iJobID = 0 then sCaller := 'INSERT' else sCaller := 'EDIT';

      iCCID := StrToInt(sCCID);
//      iCAID := qryApproval.FieldByName('CA_ID').AsInteger;
//      if self.qryApproval.FieldByName('DoorStyle').AsString <> '' then sDoorStyle := self.qryApproval.FieldByName('DoorStyle').AsString;
      //sJobNum := self.qryPCJobData.FieldByName('Jobnum').AsString;
//      if self.qryPCJobData.FieldByName('Part').AsString <> '' then sPart := self.qryPCJobData.FieldByName('Part').AsString;


      frmSampleRequest.ShowModal;
      end;
    finally
    if frmSampleRequest.iNewJobID <> 0 then
      begin
      qryFinish.Edit;
      qryFinish.FieldValues['SampleJobID'] := IntToStr(frmSampleRequest.iNewJobID);
      qryFinish.Post;
      end;

      FreeAndNil(frmSampleRequest);
//      LoadData;
      Screen.Cursor := crArrow;
    end
end;

procedure TfrmSampleProcessing.FormCreate(Sender: TObject);
begin
//  FormRev := '0.0a';
  //inherited;

end;

procedure TfrmSampleProcessing.FormShow(Sender: TObject);
begin
  //inherited;
  with qryFinish do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM CC_Main WHERE CC_ID = '+sCCID+' ');
    Open;
  end;

  if sSampleJobID <> '' then
  begin

  with qrySampleJob do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT ID, JobNum, Part FROM pcJobData WHERE ID = '+sSampleJobID+' ');
      Open;
    end;
  end;
  ToggleSamplePanels;
end;


procedure TfrmSampleProcessing.rgDoorSampleChange(Sender: TObject);
begin
  //inherited;
  ToggleSamplePanels;
end;

procedure TfrmSampleProcessing.rgPrelimSampleChange(Sender: TObject);
begin
  //inherited;
  ToggleSamplePanels;
end;

procedure TfrmSampleProcessing.ToggleSamplePanels;
begin
  // //inherited;
  if rgDoorSample.ItemIndex = 0 then
  begin
    gbDoorSampleInfo.Visible := True;
//    gbSprayOut.Visible := False;
    BitBtn1.Visible := True;
  end
    else
    begin
      gbDoorSampleInfo.Visible := False;
//      gbSprayOut.Visible := True;
      BitBtn1.Visible := False;
    end;
//  if rgPrelimSample.ItemIndex = 0 then gbPrelimSampleInfo.Visible := True else gbPrelimSampleInfo.Visible := False;
end;

end.
