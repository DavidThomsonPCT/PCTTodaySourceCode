unit ufrmCompareSUID;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData,
  cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxContainer, Vcl.StdCtrls, Datasnap.DBClient,
  Datasnap.Provider, dxmdaset, cxCheckBox;

type
  TfrmCompareSUID = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    qryFromSUID: TFDQuery;
    dsFromSUID: TDataSource;
    qryToSUID: TFDQuery;
    dsToSUID: TDataSource;
    grdFromSUID: TcxGrid;
    tvFromSUID: TcxGridDBTableView;
    tvFromSUIDComponentName: TcxGridDBColumn;
    tvFromSUIDSUID: TcxGridDBColumn;
    lvFromSUID: TcxGridLevel;
    grdToSUID: TcxGrid;
    tvToSUID: TcxGridDBTableView;
    tvToSUIDComponentName: TcxGridDBColumn;
    tvToSUIDSUID: TcxGridDBColumn;
    lvToSUID: TcxGridLevel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    txtFromUserID: TcxTextEdit;
    txtFromAppID: TcxTextEdit;
    txtFromFormID: TcxTextEdit;
    Label4: TLabel;
    txtToUserID: TcxTextEdit;
    Label5: TLabel;
    txtToAppID: TcxTextEdit;
    Label6: TLabel;
    txtToFormID: TcxTextEdit;
    Splitter1: TSplitter;
    mToSUID: TdxMemData;
    mToSUIDID: TIntegerField;
    mToSUIDComponentName: TStringField;
    mToSUIDSUID: TStringField;
    mToSUIDUserID: TStringField;
    mToSUIDAppID: TStringField;
    mToSUIDFormID: TStringField;
    mToSUIDDifferent: TStringField;
    btnCopy: TButton;
    cmdCopySUID: TFDCommand;
    tvToSUIDDifferent: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCopyClick(Sender: TObject);
    procedure tvToSUIDDifferentStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FFromUserID: String;
    FFromAppID: String;
    FFromFormID: String;
    FToUserID: String;
    FToAppID: String;
    FToFormID: String;
    FDiffFound: Boolean;
    procedure CompareSUIDs;
    procedure GetSUIDs;
    procedure SetFromUserID(const Value: String);
    procedure SetFromAppID(const Value: String);
    procedure SetFromFormID(const Value: String);
    procedure SetToAppID(const Value: String);
    procedure SetToFormID(const Value: String);
    procedure SetToUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property FromUserID: String read FFromUserID write SetFromUserID;
    property FromAppID: String read FFromAppID write SetFromAppID;
    property FromFormID: String read FFromFormID write SetFromFormID;
    property ToUserID: String read FToUserID write SetToUserID;
    property ToAppID: String read FToAppID write SetToAppID;
    property ToFormID: String read FToFormID write SetToFormID;
  end;

var
  frmCompareSUID: TfrmCompareSUID;

implementation

{$R *.dfm}

uses udmSUID;

{ TfrmCompareSUID }

procedure TfrmCompareSUID.btnCopyClick(Sender: TObject);
begin
  cmdCopySUID.ParamByName('AppID').AsString := FFromAppID;
  cmdCopySUID.ParamByName('FromUserID').AsString := FFromUserID;
  cmdCopySUID.ParamByName('ToUserID').AsString := FToUserID;
  cmdCopySUID.ParamByName('FormID').AsString := FromFormID;
  cmdCopySUID.Execute();
  GetSUIDs;
end;

procedure TfrmCompareSUID.CompareSUIDs;
var
  I, RowCount, AIndex: Integer;
  FromValue, ToValue: String;
begin
  FDiffFound := False;
  mToSUID.DisableControls;
  qryToSUID.DisableControls;
  Screen.Cursor := crHourGlass;
  mToSUID.First;
  qryFromSUID.First;
  try
    while not mToSUID.eof do
    begin
      if mToSUID.FieldByName('SUID').AsString <> qryFromSUID.FieldByName('SUID').AsString then
      begin
        mToSUID.Edit;
        mToSUID.FieldByName('Different').AsString := '1';
        mToSUID.Post;
        FDiffFound := True;
      end;
      mToSUID.Next;
      qryFromSUID.Next;
    end;
  finally
    btnCopy.Enabled := FDiffFound;
    mToSUID.First;
    qryFromSUID.First;
    mToSUID.EnableControls;
    qryFromSUID.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCompareSUID.FormShow(Sender: TObject);
var
  I: Integer;
begin
  txtFromUserID.Text := FFromUserID;
  txtFromAppID.Text := FFromAppID;
  txtFromFormID.Text := FFromFormID;

  txtToUserID.Text := FToUserID;
  txtToAppID.Text := FToAppID;
  txtToFormID.Text := FToFormID;

  GetSUIDs;
end;

procedure TfrmCompareSUID.GetSUIDs;
begin
  qryToSUID.DisableControls;
  mToSUID.DisableControls;
  try
    qryToSUID.Close;
    qryToSUID.ParamByName('UserID').AsString := FToUserID;
    qryToSUID.ParamByName('AppID').AsString := FToAppID;
    qryToSUID.ParamByName('FormID').AsString := FToFormID;
    qryToSUID.Open;

    mToSUID.Close;
    mToSUID.Open;
    while not qryToSUID.eof do
    begin
      mToSUID.Insert;
      mToSUID.FieldByName('ID').AsInteger := qryToSUID.FieldByName('ID').AsInteger;
      mToSUID.FieldByName('ComponentName').AsString := qryToSUID.FieldByName('ComponentName').AsString;
      mToSUID.FieldByName('SUID').AsString := qryToSUID.FieldByName('SUID').AsString;
      mToSUID.FieldByName('UserID').AsString := qryToSUID.FieldByName('UserID').AsString;
      mToSUID.FieldByName('AppID').AsString := qryToSUID.FieldByName('AppID').AsString;
      mToSUID.FieldByName('FormID').AsString := qryToSUID.FieldByName('FormID').AsString;
      mToSUID.Post;
      qryToSUID.Next;
    end;

    mToSUID.First;

    qryFromSUID.Close;
    qryFromSUID.ParamByName('UserID').AsString := FFromUserID;
    qryFromSUID.ParamByName('AppID').AsString := FFromAppID;
    qryFromSUID.ParamByName('FormID').AsString := FFromFormID;
    qryFromSUID.Open;
    CompareSUIDs;
  finally
    qryToSUID.EnableControls;
    mToSUID.EnableControls;
  end;
end;

procedure TfrmCompareSUID.SetFromAppID(const Value: String);
begin
  FFromAppID := Value;
end;

procedure TfrmCompareSUID.SetFromFormID(const Value: String);
begin
  FFromFormID := Value;
end;

procedure TfrmCompareSUID.SetFromUserID(const Value: String);
begin
  FFromUserID := Value;
end;

procedure TfrmCompareSUID.SetToAppID(const Value: String);
begin
  FToAppID := Value;
end;

procedure TfrmCompareSUID.SetToFormID(const Value: String);
begin
  FToFormID := Value;
end;

procedure TfrmCompareSUID.SetToUserID(const Value: String);
begin
  FToUserID := Value;
end;

procedure TfrmCompareSUID.tvToSUIDDifferentStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Different: String;
begin
  if not VarIsNull(ARecord.Values[AItem.Index]) then
  begin
    Different := ARecord.Values[AItem.Index];
    if Different = '1' then AStyle := dmSUID.styDifferent;
  end;
end;

end.
