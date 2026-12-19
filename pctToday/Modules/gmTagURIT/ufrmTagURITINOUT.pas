unit ufrmTagURITINOUT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxRichEdit, cxDBRichEdit,
  System.Notification, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, System.DateUtils, dxUIAClasses,
  dxDateTimeWheelPicker, cxTimeEdit, dxBarBuiltInMenu, cxPC;

type
  TfrmTagURITINOUT = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsTagURIT: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    datTagURIT: TFDQuery;
    qryChange: TFDQuery;
    qryStatus: TFDQuery;
    dsChange: TDataSource;
    dsStatus: TDataSource;
    qryUsers: TFDQuery;
    dsUsers: TDataSource;
    btnKill: TButton;
    datKill: TFDQuery;
    dsKill: TDataSource;
    updStatus: TFDCommand;
    qryOwner: TFDQuery;
    dsPriority: TDataSource;
    qryPriority: TFDQuery;
    datTime: TFDQuery;
    dsTime: TDataSource;
    Splitter1: TSplitter;
    qryAppName: TFDQuery;
    dsAppName: TDataSource;
    insAppName: TFDCommand;
    qryDepartment: TFDQuery;
    dsDepartment: TDataSource;
    cmdAddDepartment: TFDCommand;
    qryAppChanges: TFDQuery;
    dsAppChanges: TDataSource;
    updAppChanges: TFDCommand;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    pnlTagURIT: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    cbIT: TcxDBLookupComboBox;
    cbStatusID: TcxDBLookupComboBox;
    cbChangeID: TcxDBLookupComboBox;
    reNotes: TcxDBRichEdit;
    cbPriorityID: TcxDBLookupComboBox;
    cbAppID: TcxDBLookupComboBox;
    cbDepartment: TcxDBLookupComboBox;
    mAppLines: TcxMemo;
    pnltagTime: TJvCaptionPanel;
    grdTime: TcxGrid;
    tvTime: TcxGridDBTableView;
    tvTimeID: TcxGridDBColumn;
    tvTimetagMainID: TcxGridDBColumn;
    tvTimeTaskDate: TcxGridDBColumn;
    tvTimeStartTime: TcxGridDBColumn;
    tvTimeEndTime: TcxGridDBColumn;
    tvTimeMinutesWorked: TcxGridDBColumn;
    tvTimeUserID: TcxGridDBColumn;
    tvTimeHoursWorked: TcxGridDBColumn;
    tvTimeStatusID: TcxGridDBColumn;
    lvTime: TcxGridLevel;
    delAppChanges: TFDCommand;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnKillClick(Sender: TObject);
    procedure cbStatusIDPropertiesInitPopup(Sender: TObject);
    procedure cbStatusIDPropertiesCloseUp(Sender: TObject);
    procedure datTagURITBeforePost(DataSet: TDataSet);
    procedure reNotesDblClick(Sender: TObject);
    procedure datTagURITAfterOpen(DataSet: TDataSet);
    procedure datTimeNewRecord(DataSet: TDataSet);
    procedure datTimeBeforePost(DataSet: TDataSet);
    procedure tvTimeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cbAppIDPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure cbDepartmentPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure mAppLinesPropertiesChange(Sender: TObject);
  private
    FtagMainID, FStatusID: integer;
    FUserID: String;
    FLinesChanged : boolean;
    function GetStatusOwner(const aStatus: String): String;
    procedure AddAppName(const aAppName: String);
    procedure AddDepartment(const aDepartment: String);
    procedure SaveAppLines(const aTagMainID: integer; aChanges: TcxMemo);
    procedure LoadAppLines(const atagMainID: integer; aChanges: TcxMemo);
    { Private declarations }
  public
    { Public declarations }
    property tagMainID: integer read FtagMainID write FtagMainID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTagURITINOUT: TfrmTagURITINOUT;

implementation

uses udmTagURIT, ufrmRichTextEdit;

{$R *.dfm}

procedure TfrmTagURITINOUT.acCancelExecute(Sender: TObject);
begin
  datTagURIT.Cancel;
  datTime.Cancel;
end;

procedure TfrmTagURITINOUT.acNewExecute(Sender: TObject);
begin
  if datTagURIT.State in [dsEdit, dsInsert] then datTagURIT.Post;
  if datTime.State in [dsEdit, dsInsert] then datTime.Post;
  datTagURIT.Insert;
  LoadAppLines(FtagMainID, mAppLines);

//  edtDescription.SetFocus;
end;

procedure TfrmTagURITINOUT.acSaveExecute(Sender: TObject);
begin
  if datTagURIT.State in [dsEdit, dsInsert] then datTagURIT.Post;
  if datTime.State in [dsEdit, dsInsert] then datTime.Post;
  SaveAppLines(FtagMainID, mAppLines);
  Close;
end;

procedure TfrmTagURITINOUT.AddAppName(const aAppName: String);
begin
  insAppName.ParamByName('AppName').AsString := aAppName;
  insAppName.Execute();
  qryAppName.Close;
  qryAppName.Open();
end;

procedure TfrmTagURITINOUT.AddDepartment(const aDepartment: String);
begin
  cmdAddDepartment.ParamByName('Department').AsString := aDepartment;
  cmdAddDepartment.Execute();
  qryDepartment.Close;
  qryDepartment.Open();
end;

procedure TfrmTagURITINOUT.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datTagURIT.Active and ((datTagURIT.State in [dsEdit, dsInsert]) or FLinesChanged)) or
     (datTime.Active and ((datTime.State in [dsEdit, dsInsert]) or FLinesChanged));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmTagURITINOUT.SaveAppLines(const aTagMainID: integer; aChanges: TcxMemo);
var
  sLines: String;
  iLineID: integer;
begin
  if aChanges.Lines.Count = 0 then exit;

  delAppChanges.ParamByName('tagMainID').AsInteger := aTagMainID;
  delAppChanges.Execute();

  for var I := 0 to aChanges.Lines.Count - 1 do
  begin
    iLineID := I + 1;
    sLines := aChanges.Lines[I];
    updAppChanges.ParamByName('tagMainID').AsInteger := aTagMainID;
    updAppChanges.ParamByName('LineID').AsInteger := iLineID;
    updAppChanges.ParamByName('Line').AsString := sLines;
    updAppChanges.Execute();
  end;
end;

procedure TfrmTagURITINOUT.btnKillClick(Sender: TObject);
begin
  if (MessageDlg('Are you Sure?', mtConfirmation, [mbOK, mbCancel], 0) = mrOk) then
  begin
    if datTagURIT.State in [dsEdit, dsinsert] then datTagURIT.Post;
    datKill.Close;
    datKill.ParamByName('ID').AsInteger := FtagMainID;
    datKill.Open();
    datKill.Edit;
    datKill.FieldByName('tagID').AsInteger := FtagMainID;
    datKill.FieldByName('LoggedBy').AsString := FUserID;
    datKill.FieldByName('LoggedDate').AsDateTime := Now;
    datKill.Post;
    datKill.Close;
    updStatus.ParamByName('ID').AsInteger := FtagMainID;
    updStatus.Execute();
  end;
  datTagURIT.Close;
  datTagURIT.ParamByName('ID').AsInteger := FtagMainID;
  datTagURIT.Open;
end;

procedure TfrmTagURITINOUT.cbAppIDPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  AddAppName(AText);
end;

procedure TfrmTagURITINOUT.cbDepartmentPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  AddDepartment(AText);
end;

procedure TfrmTagURITINOUT.cbStatusIDPropertiesCloseUp(Sender: TObject);
begin
  qryStatus.Filtered := False;
  if (ContainsText(FUserID,'DavidT')) or (ContainsText(FUserID,'JakeS')) then
  begin
    if not(datTagURIT.State in [dsEdit, dsinsert]) then datTagURIT.Edit;
    datTagURIT.FieldByName('IT').AsString := GetStatusOwner(cbStatusID.Text);
  end;
end;

procedure TfrmTagURITINOUT.cbStatusIDPropertiesInitPopup(Sender: TObject);
begin
  qryStatus.Filtered := True;
end;

procedure TfrmTagURITINOUT.reNotesDblClick(Sender: TObject);
var
  MS: TMemoryStream;
  frmRichTextEdit: TfrmRichTextEdit;
begin
  MS := TMemoryStream.Create;
  try
    reNotes.Lines.SaveToStream(MS);
    frmRichTextEdit := TfrmRichTextEdit.Create(nil);
    try
      frmRichTextEdit.DocumentStream := MS;
      frmRichTextEdit.ShowModal;

      if frmRichTextEdit.Modified then
      begin
        if not (datTagURIT.State in [dsInsert, dsEdit]) then
          datTagURIT.Edit;
        MS.Position := 0;
        reNotes.Lines.LoadFromStream(MS);
        datTagURIT.Post;
      end;
    finally
      frmRichTextEdit.Free;
    end;
  finally
    MS.Free;
  end;
end;

procedure TfrmTagURITINOUT.tvTimeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvTimeTaskDate) or
      (AItem = tvTimeStartTime) or
       (AItem = tvTimeEndTime) or
        (AItem = tvTimeStatusID)  or
         (AItem = tvTimeMinutesWorked)then AAllow := True;
end;

procedure TfrmTagURITINOUT.datTagURITAfterOpen(DataSet: TDataSet);
begin
  FStatusID := DataSet.FieldByName('StatusID').AsInteger;
end;

procedure TfrmTagURITINOUT.datTagURITBeforePost(DataSet: TDataSet);
begin
  if FStatusID <> DataSet.FieldByName('StatusID').AsInteger then
  begin
    DataSet.FieldByName('TagOut').AsDateTime := Now;
    DataSet.FieldByName('TagIn').AsDateTime := Now;
  end;
  FStatusID := DataSet.FieldByName('StatusID').AsInteger;
end;

procedure TfrmTagURITINOUT.datTimeBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('UserID').AsString := FUserID;
end;

procedure TfrmTagURITINOUT.datTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('tagMainID').AsInteger := FtagMainID;
  DataSet.FieldByName('UserID').AsString := FUserID;
  DataSet.FieldByName('TaskDate').AsDateTime := Now;
end;

procedure TfrmTagURITINOUT.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datTagURIT.State in [dsEdit, dsinsert]) or
      (datTime.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datTagURIT.State in [dsEdit, dsInsert] then datTagURIT.Post;
      if datTime.State in [dsEdit, dsInsert] then datTime.Post;
    end
    else
    begin
      datTagURIT.Cancel;
      datTime.Cancel;
    end;
  end;
end;

procedure TfrmTagURITINOUT.FormShow(Sender: TObject);
begin
  FLinesChanged := False;

  qryAppName.Close;
  qryAppName.Open();

  qryChange.Close;
  qryChange.Open();

  qryStatus.Close;
  qryStatus.Open();

  qryPriority.Close;
  qryPriority.Open();

  qryUsers.Close;
  qryUsers.Open();

  qryDepartment.Close;
  qryDepartment.Open();

  datTagURIT.Close;
  datTagURIT.ParamByName('ID').AsInteger := FtagMainID;
  datTagURIT.Open;

  datTime.Close;
  datTime.ParamByName('tagMainID').AsInteger := FtagMainID;
  datTime.Open;

  LoadAppLines(FtagMainID, mAppLines);

  tvTime.DataController.Filter.BeginUpdate;
  try
    tvTime.DataController.Filter.Root.Clear;
    tvTime.DataController.Filter.Root.AddItem
          (tvTimeUserID, foEqual, FUserID, FUserID);
  finally
    tvTime.DataController.Filter.Active := True;
    tvTime.DataController.Filter.EndUpdate;
  end;
end;

function TfrmTagURITINOUT.GetStatusOwner(const aStatus: String): String;
begin
  Result := '';
  qryOwner.Close;
  qryOwner.ParamByName('Status').AsString := aStatus;
  qryOwner.Open();
  if qryOwner.RecordCount = 1 then
  begin
    if Length(qryOwner.FieldByName('Owner').AsString) > 0 then
    begin
      Result := qryOwner.FieldByName('Owner').AsString;
    end;
  end;
  qryOwner.Close;
end;

procedure TfrmTagURITINOUT.LoadAppLines(const atagMainID: integer; aChanges: TcxMemo);
begin
  qryAppChanges.Close;
  qryAppChanges.ParamByName('tagMainID').AsInteger := atagMainID;
  qryAppChanges.Open();

  aChanges.Lines.Clear;
  while not qryAppChanges.eof do
  begin
    aChanges.Lines.Append
      (qryAppChanges.FieldByName('Changes').AsString);
    qryAppChanges.Next;
  end;
  qryAppChanges.Close;
  FLinesChanged := False;
end;

procedure TfrmTagURITINOUT.mAppLinesPropertiesChange(Sender: TObject);
begin
  FLinesChanged := True;
end;

end.



