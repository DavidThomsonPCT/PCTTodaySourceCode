unit ufrmMfgRatios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.ImageList,
  Vcl.ImgList, dxmdaset, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit,
  Vcl.StdCtrls, Datasnap.DBClient, Datasnap.Provider, System.UITypes;

type
  TfrmMfgRatios = class(TForm)
    img: TImageList;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsRatios: TDataSource;
    tvRatios: TcxGridDBTableView;
    lvRatios: TcxGridLevel;
    grdRatios: TcxGrid;
    datRatios: TADODataSet;
    dspRatios: TDataSetProvider;
    cdsRatios: TClientDataSet;
    tvRatiosID: TcxGridDBColumn;
    tvRatiosDepartment: TcxGridDBColumn;
    tvRatiosLower: TcxGridDBColumn;
    tvRatiosUpper: TcxGridDBColumn;
    tvRatiosLowerExtreme: TcxGridDBColumn;
    tvRatiosUpperExtreme: TcxGridDBColumn;
    tvRatiosIgnoreHoursBelow: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure tvRatiosEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure GetData();
  public
    { Public declarations }
  end;

var
  frmMfgRatios: TfrmMfgRatios;

implementation

{$R *.dfm}

uses udmMfgQuantities;

{ TfrmYellow }

procedure TfrmMfgRatios.acCancelExecute(Sender: TObject);
begin
  cdsRatios.CancelUpdates;
  GetData();
end;

procedure TfrmMfgRatios.acSaveExecute(Sender: TObject);
begin
  if cdsRatios.State in [dsInsert,dsEdit] then cdsRatios.Post;
  if cdsRatios.ChangeCount > 0 then cdsRatios.ApplyUpdates(0);
  GetData();
end;

procedure TfrmMfgRatios.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (cdsRatios.Active) and ((cdsRatios.State in [dsInsert,dsEdit]) or (cdsRatios.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMfgRatios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsRatios.State in [dsInsert,dsEdit] then cdsRatios.Post;

  if ((cdsRatios.State in [dsInsert,dsEdit]) or (cdsRatios.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      if cdsRatios.ChangeCount > 0 then cdsRatios.ApplyUpdates(0)
    else
      cdsRatios.CancelUpdates;
  end;
end;

procedure TfrmMfgRatios.FormShow(Sender: TObject);
begin
  GetData();
end;

procedure TfrmMfgRatios.GetData();
begin
  cdsRatios.Close;
  cdsRatios.Open;
end;

procedure TfrmMfgRatios.tvRatiosEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvRatiosDepartment) or (AItem = tvRatiosID) then AAllow := False;
end;

end.
