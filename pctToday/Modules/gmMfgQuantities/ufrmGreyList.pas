unit ufrmGreyList;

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
  TfrmGreyList = class(TForm)
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datGreyList: TADODataSet;
    dsGreyList: TDataSource;
    tvGrey: TcxGridDBTableView;
    lvGrey: TcxGridLevel;
    grdGrey: TcxGrid;
    tvGreyID: TcxGridDBColumn;
    tvGreyDescription: TcxGridDBColumn;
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
  frmGreyList: TfrmGreyList;

implementation

{$R *.dfm}

uses udmPartsQtyDataEntry;

procedure TfrmGreyList.acCancelExecute(Sender: TObject);
begin
  datGreyList.Cancel;
end;

procedure TfrmGreyList.acSaveExecute(Sender: TObject);
begin
  if datGreyList.State in [dsEdit, dsinsert] then datGreyList.Post;
end;

procedure TfrmGreyList.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datGreyList.Active and (datGreyList.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmGreyList.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datGreyList.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datGreyList.Post;
  end;
end;

procedure TfrmGreyList.FormShow(Sender: TObject);
begin
  datGreyList.Close;
  datGreyList.Open;
end;

end.
