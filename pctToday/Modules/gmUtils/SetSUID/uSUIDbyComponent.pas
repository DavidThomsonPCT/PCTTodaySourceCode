unit uSUIDbyComponent;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxTextEdit, Vcl.StdCtrls,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, Vcl.Menus, System.UITypes, dxScrollbarAnnotations;

type
  TfrmSUIDByComponent = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    qryComponentSUID: TFDQuery;
    dsComponentSUID: TDataSource;
    tvID: TcxGridDBColumn;
    tvComponentName: TcxGridDBColumn;
    tvSUID: TcxGridDBColumn;
    tvUserID: TcxGridDBColumn;
    tvAppID: TcxGridDBColumn;
    tvFormID: TcxGridDBColumn;
    Label4: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtComponentName: TEdit;
    edtUser: TEdit;
    edtApp: TEdit;
    edtForm: TEdit;
    cmdResetComponentSUID: TFDCommand;
    MainMenu1: TMainMenu;
    SQL1: TMenuItem;
    ResetComponentSUID1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure edtComponentNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtComponentNameExit(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure ResetComponentSUID1Click(Sender: TObject);
  private
    FComponentName: String;
    FUserID: String;
    FAppID: String;
    FFormID: String;
    { Private declarations }
    procedure Filter();
    procedure SetComponentName(const Value: String);
    procedure SetAppID(const Value: String);
    procedure SetFormID(const Value: String);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property ComponentName: String read FComponentName write SetComponentName;
    property UserID: String read FUserID write SetUserID;
    property AppID: String read FAppID write SetAppID;
    property FormID: String read FFormID write SetFormID;
  end;

var
  frmSUIDByComponent: TfrmSUIDByComponent;

implementation

{$R *.dfm}

uses udmSUID;

procedure TfrmSUIDByComponent.edtComponentNameExit(Sender: TObject);
begin
  Filter;
end;

procedure TfrmSUIDByComponent.edtComponentNameKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then Filter;
end;

procedure TfrmSUIDByComponent.Filter;
var
  slFilter: TStringList;
  sFilter, sComponentName, sUserID, sAppID, sFormID: String;
  I: Integer;
begin
  Screen.Cursor := crHourGlass;
  qryComponentSUID.DisableControls;
  try
    slFilter := TStringList.Create;
    if Length(edtComponentName.Text) > 0 then
    begin
      sComponentName := edtComponentName.Text+'%';
      slFilter.Append('Upper(ComponentName) LIKE '+QuotedStr(UpperCase(sComponentName)));
    end;

    if Length(edtUser.Text) > 0 then
    begin
      sUserID := edtUser.Text+'%';
      slFilter.Append('Upper(UserID) LIKE '+QuotedStr(UpperCase(sUserID)));
    end;

    if Length(edtApp.Text) > 0 then
    begin
      sAppID := edtApp.Text+'%';
      slFilter.Append('Upper(AppID) LIKE '+QuotedStr(UpperCase(sAppID)));
    end;

    if Length(edtForm.Text) > 0 then
    begin
      sFormID := edtForm.Text+'%';
      slFilter.Append('Upper(FormID) LIKE '+QuotedStr(UpperCase(sFormID)));
    end;

    for I := 0 to slFilter.Count - 1 do
    begin
      sFilter := sFilter + slFilter.Strings[i]+ ' AND ';
    end;
    slFilter.Free;

    if Length(sFilter) > 0 then
    begin
      sFilter := Copy(sFilter,1,Length(sFilter)-5);
      qryComponentSUID.Filter := sFilter;
      qryComponentSUID.Filtered := True;
    end
    else
      qryComponentSUID.Filtered := False;

  finally
    qryComponentSUID.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmSUIDByComponent.FormShow(Sender: TObject);
begin
  qryComponentSUID.Close;
  qryComponentSUID.Open();
end;

procedure TfrmSUIDByComponent.ResetComponentSUID1Click(Sender: TObject);
begin
  if (MessageDlg('Reset Previous?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    cmdResetComponentSUID.ParamByName('DoPrevious').AsString := 'Y'
  else
    cmdResetComponentSUID.ParamByName('DoPrevious').AsString := 'N';

  if (MessageDlg('Continue?.', mtConfirmation, [mbOK, mbCancel], 0) = mrOk) then
  begin
    try
      Screen.Cursor := crHourGlass;
      qryComponentSUID.DisableControls;

      cmdResetComponentSUID.Execute();
    finally
      qryComponentSUID.Close;
      qryComponentSUID.Open;
      qryComponentSUID.EnableControls;
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmSUIDByComponent.SetAppID(const Value: String);
begin
  FAppID := Value;
end;

procedure TfrmSUIDByComponent.SetComponentName(const Value: String);
begin
  FComponentName := Value;
end;

procedure TfrmSUIDByComponent.SetFormID(const Value: String);
begin
  FFormID := Value;
end;

procedure TfrmSUIDByComponent.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmSUIDByComponent.tvDblClick(Sender: TObject);
var
  iRecordID: integer;
begin
  iRecordID := tv.Controller.SelectedRecords[0].RecordIndex;

  FComponentName := tv.DataController.GetValue(iRecordID, tvComponentName.Index);
  FUserID := tv.DataController.GetValue(iRecordID, tvUserID.Index);
  FAppID := tv.DataController.GetValue(iRecordID, tvAppID.Index);
  FFormID := tv.DataController.GetValue(iRecordID, tvFormID.Index);
  Close;
end;

end.
