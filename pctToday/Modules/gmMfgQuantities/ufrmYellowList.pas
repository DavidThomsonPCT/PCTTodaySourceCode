unit ufrmYellowList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmYellowList = class(TForm)
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datYellowList: TADODataSet;
    dsYellowList: TDataSource;
    tvYellow: TcxGridDBTableView;
    lvYellow: TcxGridLevel;
    grdYellow: TcxGrid;
    tvYellowID: TcxGridDBColumn;
    tvYellowDescription: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmYellowList: TfrmYellowList;

implementation

{$R *.dfm}

uses udmPartsQtyDataEntry;

procedure TfrmYellowList.acCancelExecute(Sender: TObject);
begin
  datYellowList.Cancel;
end;

procedure TfrmYellowList.acSaveExecute(Sender: TObject);
begin
  if datYellowList.State in [dsEdit, dsinsert] then datYellowList.Post;
end;

procedure TfrmYellowList.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datYellowList.Active and (datYellowList.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmYellowList.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datYellowList.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datYellowList.Post;
  end;
end;

procedure TfrmYellowList.FormShow(Sender: TObject);
begin
  datYellowList.Close;
  datYellowList.Open;
end;

end.
