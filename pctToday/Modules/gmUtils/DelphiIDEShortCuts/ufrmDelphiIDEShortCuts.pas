unit ufrmDelphiIDEShortCuts;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, System.ImageList, Vcl.ImgList, cxImageList,
  Vcl.ExtCtrls, Vcl.AppEvnts, Vcl.StdCtrls, cxClasses, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.Menus, System.Actions, Vcl.ActnList, cxCheckBox,
  FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs,
  System.IOUtils, System.UITypes;

type
  TfrmDelphiIDEShortCuts = class(TForm)
    pnlTop: TPanel;
    pnlMain: TJvCaptionPanel;
    conDB: TFDConnection;
    tvSC: TcxGridDBTableView;
    lvSC: TcxGridLevel;
    grdSC: TcxGrid;
    datShortcuts: TFDQuery;
    dsShortcuts: TDataSource;
    Label1: TLabel;
    edtFind: TEdit;
    tvSCShortcut: TcxGridDBColumn;
    tvSCDescription: TcxGridDBColumn;
    tvSCIDEVersion: TcxGridDBColumn;
    tvSCFavs: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styBold: TcxStyle;
    styOdd: TcxStyle;
    btnFavs: TButton;
    ApplicationEvents2: TApplicationEvents;
    TrayIcon1: TTrayIcon;
    cxImageList1: TcxImageList;
    PopupMenu1: TPopupMenu;
    Edit1: TMenuItem;
    N1: TMenuItem;
    Save1: TMenuItem;
    Cancel1: TMenuItem;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure ApplicationEvents2Minimize(Sender: TObject);
    procedure TrayIcon1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSCEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure Edit1Click(Sender: TObject);
    procedure btnFavsClick(Sender: TObject);
    procedure edtFindKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    ShowFavs, Filtering, EditingAllowed: boolean;
    function CheckForSQLiteDB: Boolean;
    procedure SetEditing();
    procedure SetFavs();
    procedure SetFiltering();
  public
    { Public declarations }
  end;

var
  frmDelphiIDEShortCuts: TfrmDelphiIDEShortCuts;

implementation

{$R *.dfm}

procedure TfrmDelphiIDEShortCuts.acCancelExecute(Sender: TObject);
begin
  if datShortcuts.State in [dsInsert,dsEdit] then datShortcuts.Post;
  if datShortcuts.ChangeCount > 0 then datShortcuts.CancelUpdates;
end;

procedure TfrmDelphiIDEShortCuts.acSaveExecute(Sender: TObject);
var
  iErrors: integer;
begin
  if datShortcuts.State in [dsEdit, dsInsert] then datShortcuts.Post;
  if datShortcuts.ChangeCount > 0 then
  begin
    conDB.StartTransaction;
    iErrors := datShortcuts.ApplyUpdates;
    if iErrors = 0 then
    begin
      datShortcuts.CommitUpdates;
      conDB.Commit;
    end
    else
    conDB.Rollback;
  end;
end;

procedure TfrmDelphiIDEShortCuts.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
          (((datShortcuts.Active) and
            (datShortcuts.State in [dsEdit, dsInsert]) or (datShortCuts.ChangeCount > 0)));

  acCancel.Enabled :=
          (((datShortcuts.Active) and
            (datShortcuts.State in [dsEdit, dsInsert]) or (datShortCuts.ChangeCount > 0)));
end;

procedure TfrmDelphiIDEShortCuts.ApplicationEvents2Minimize(Sender: TObject);
begin
  ShowWindow(Application.Handle, SW_HIDE);
  TrayIcon1.Visible := True;
  TrayIcon1.BalloonTitle := 'Delphi IDE Shorcuts';
  TrayIcon1.BalloonHint := 'Delphi IDE Shorcuts';
  TrayIcon1.BalloonFlags := bfInfo;
  TrayIcon1.ShowBalloonHint;
  TrayIcon1.IconIndex := 0;
end;

procedure TfrmDelphiIDEShortCuts.btnFavsClick(Sender: TObject);
begin
  if ShowFavs then
  begin
    ShowFavs := False;
  end
  else
  begin
    ShowFavs := True;
  end;

  SetFavs();
end;

function TfrmDelphiIDEShortCuts.CheckForSQLiteDB: Boolean;
var
  dbFileName: String;
begin
  dbFileName := ChangeFileExt(Application.ExeName, '.db');
  Result := FileExists(dbFileName);
end;

procedure TfrmDelphiIDEShortCuts.Edit1Click(Sender: TObject);
begin
  if EditingAllowed then
  begin
    EditingAllowed := False;
  end
  else
  begin
    EditingAllowed := True;
  end;
  SetEditing();
end;

procedure TfrmDelphiIDEShortCuts.edtFindKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if Length(EdtFind.Text) > 0 then
      Filtering := true
    else
      Filtering := true;

    SetFiltering();
  end;
end;

procedure TfrmDelphiIDEShortCuts.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datShortcuts.State in [dsEdit, dsInsert] then datShortcuts.Post;
  if datShortcuts.ChangeCount > 0 then
  begin
    if (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      acSaveExecute(Self);
    end;
  end;
end;

procedure TfrmDelphiIDEShortCuts.FormShow(Sender: TObject);
begin
  if not(CheckForSQLiteDB) then
  begin
    MessageDlg('Not Database file.', mtError, [mbOK], 0);
    exit;
  end;

  EditingAllowed := False;
  Filtering := False;
  ShowFavs := False;
  datShortcuts.Close;
  datShortcuts.Open;

  SetEditing();
  SetFavs();
  SetFiltering();
end;

procedure TfrmDelphiIDEShortCuts.SetEditing;
begin
  if EditingAllowed then
  begin
    pnlMain.Caption := 'IDE ShortCuts - Editing';
    Edit1.Checked := True;
  end
  else
  begin
    pnlMain.Caption := 'IDE ShortCuts';
    Edit1.Checked := False;
  end;
end;

procedure TfrmDelphiIDEShortCuts.SetFavs;
begin
  if ShowFavs then
  begin
    tvSC.DataController.Filter.BeginUpdate;
    try
      tvSC.DataController.Filter.Root.Clear;
      tvSC.DataController.Filter.Root.AddItem(tvSCFavs, foEqual, 'true', 'true');
    finally
      tvSC.DataController.Filter.Active := True;
      tvSC.DataController.Filter.EndUpdate;
    end;
  end
  else
  begin
    tvSC.DataController.Filter.BeginUpdate;
    try
      tvSC.DataController.Filter.Root.Clear;
    finally
      tvSC.DataController.Filter.Active := False;
      tvSC.DataController.Filter.EndUpdate;
    end;
  end;
end;

procedure TfrmDelphiIDEShortCuts.SetFiltering;
begin
  if Filtering then
  begin
    datShortcuts.Filtered := True;
    datShortcuts.Filter := 'Description LIKE '+QuotedStr('%'+edtFind.Text+'%') +
       'or ShortCut LIKE '+QuotedStr('%'+edtFind.Text+'%');
  end
  else
  begin
    datShortcuts.Filtered := False;
  end;
end;

procedure TfrmDelphiIDEShortCuts.TrayIcon1Click(Sender: TObject);
begin
  TrayIcon1.Visible := False;
  ShowWindow(Application.Handle, SW_SHOWNORMAL);
  WindowState := wsNormal;
  SetWindowPos(Handle, HWND_TOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  SetWindowPos(Handle, HWND_NOTOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
end;

procedure TfrmDelphiIDEShortCuts.tvSCEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := EditingAllowed;
end;

end.
