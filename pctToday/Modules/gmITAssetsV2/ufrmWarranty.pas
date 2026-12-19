unit ufrmWarranty;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, Vcl.StdCtrls,
  cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  Vcl.Menus, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, System.ImageList, Vcl.ImgList, cxImageList,
  Vcl.PlatformDefaultStyleActnCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, cxCalendar,
  Vcl.ComCtrls, Winapi.ShlObj, cxShellCommon, cxListView, cxShellListView;

type
  TcxDragNodeControlObject = class(TcxDragControlObject);

  TfrmWarranty = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label9: TLabel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datWarranty: TFDQuery;
    dsWarranty: TDataSource;
    edtNotes: TcxDBMemo;
    edtExpiredDate: TcxDBDateEdit;
    edtExtendedDate: TcxDBDateEdit;
    cxShellListView1: TcxShellListView;
    btnWarrantyDocs: TButton;
    Label4: TLabel;
    qryWarrantyDocsPath: TFDQuery;
    pnlDummyListView: TPanel;
    edtAssetID: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAssetIDClick(Sender: TObject);
    procedure datWarrantyNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datWarrantyAfterOpen(DataSet: TDataSet);
    procedure btnWarrantyDocsClick(Sender: TObject);
  private
    { Private declarations }
    FAssetID: integer;
    WarrantyDocsPath : String;
    procedure SetAssetID(const Value: integer);
    function GetWarrantyDocsPath(): String;
  protected
  public
    { Public declarations }
    property AssetID: integer read FAssetID write SetAssetID;
  end;

var
  frmWarranty: TfrmWarranty;

implementation

{$R *.dfm}

uses udmAssets;

{ TfrmPrinter }

procedure TfrmWarranty.acCancelExecute(Sender: TObject);
begin
  datWarranty.Cancel;
end;

procedure TfrmWarranty.acNewExecute(Sender: TObject);
begin
  if datWarranty.State in [dsEdit, dsInsert] then datWarranty.Post;
  datWarranty.Insert;
  edtExpiredDate.SetFocus;
end;

procedure TfrmWarranty.acSaveExecute(Sender: TObject);
begin
  if datWarranty.State in [dsEdit, dsInsert] then datWarranty.Post;
end;

procedure TfrmWarranty.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
   acSave.Enabled :=
    datWarranty.Active and (datWarranty.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;

  acNew.Enabled := datWarranty.RecordCount = 0;
end;

procedure TfrmWarranty.btnAssetIDClick(Sender: TObject);
begin
  if not(datWarranty.State in [dsEdit, dsinsert]) then datWarranty.Edit;
  datWarranty.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID('Printer');
end;

procedure TfrmWarranty.btnWarrantyDocsClick(Sender: TObject);
var
  WarrantyPath: String;
begin
  WarrantyPath := WarrantyDocsPath + '\'+IntToStr(datWarranty.FieldByName('AssetID').AsInteger);
  if not(DirectoryExists(WarrantyPath)) then
  begin
    ForceDirectories(WarrantyPath);
    cxShellListView1.Visible := True;
    cxShellListView1.Enabled := True;
    pnlDummyListView.Visible := False;
    cxShellListView1.Root.BrowseFolder := bfCustomPath;
    cxShellListView1.Root.CustomPath := WarrantyPath;
    cxShellListView1.InnerListView.Column[0].Width := 250;
    cxShellListView1.InnerListView.Column[1].Width := 70;
    cxShellListView1.InnerListView.Column[2].Width := 200;
    cxShellListView1.InnerListView.Column[3].Width := 135;
  end;
end;

procedure TfrmWarranty.datWarrantyAfterOpen(DataSet: TDataSet);
var
  WarrantyPath: String;
begin
  WarrantyPath := WarrantyDocsPath + '\'+IntToStr(DataSet.FieldByName('AssetID').AsInteger);
  if DirectoryExists(WarrantyPath) then
  begin
    cxShellListView1.Visible := True;
    cxShellListView1.Enabled := True;
    pnlDummyListView.Visible := False;
    cxShellListView1.Root.BrowseFolder := bfCustomPath;
    cxShellListView1.Root.CustomPath := WarrantyPath;
    cxShellListView1.InnerListView.Column[0].Width := 250;
    cxShellListView1.InnerListView.Column[1].Width := 70;
    cxShellListView1.InnerListView.Column[2].Width := 200;
    cxShellListView1.InnerListView.Column[3].Width := 135;
    btnWarrantyDocs.Enabled := False;
  end
  else
  begin
    cxShellListView1.Enabled := False;
    btnWarrantyDocs.Enabled := True;
  end;
  edtAssetID.Text := IntToStr(DataSet.FieldByName('AssetID').AsInteger);
end;

procedure TfrmWarranty.datWarrantyNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := FAssetID;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmWarranty.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datWarranty.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datWarranty.State in [dsEdit, dsInsert] then datWarranty.Post;
    end
    else
    begin
      datWarranty.Cancel;
    end;
  end;
end;

procedure TfrmWarranty.FormShow(Sender: TObject);
begin
  WarrantyDocsPath := GetWarrantyDocsPath();

  edtAssetID.Text := IntToStr(FAssetID);

  datWarranty.Close;
  datWarranty.ParamByName('AssetID').AsInteger := FAssetID;
  datWarranty.Open();
end;

function TfrmWarranty.GetWarrantyDocsPath: String;
begin
  Result := '';
  qryWarrantyDocsPath.Close;
  qryWarrantyDocsPath.Open();
  if qryWarrantyDocsPath.RecordCount = 1 then
    Result := qryWarrantyDocsPath.FieldByName('Value').AsString;
  qryWarrantyDocsPath.Close;
end;

procedure TfrmWarranty.SetAssetID(const Value: integer);
begin
  FAssetID := Value;
end;

end.
