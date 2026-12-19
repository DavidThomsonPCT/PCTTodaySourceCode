unit ufrmReviewClosedReason;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Vcl.AppEvnts,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Data.DB;

type
  TfrmReviewClosedReason = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsReviewReason: TDataSource;
    ToolButton1: TToolButton;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvID: TcxGridDBColumn;
    tvReviewReason: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    datReviewReason: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmReviewClosedReason: TfrmReviewClosedReason;

implementation

uses uGasBinder, udmReviewClosedReason;

{$R *.dfm}

procedure TfrmReviewClosedReason.acCancelExecute(Sender: TObject);
begin
  inherited;
  datReviewReason.Cancel;
end;

procedure TfrmReviewClosedReason.acNewExecute(Sender: TObject);
begin
  inherited;
  if datReviewReason.State in [dsEdit, dsInsert] then datReviewReason.Post;
  datReviewReason.Insert;
end;

procedure TfrmReviewClosedReason.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datReviewReason.State in [dsEdit, dsInsert] then datReviewReason.Post;
end;

procedure TfrmReviewClosedReason.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datReviewReason.Active and (datReviewReason.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmReviewClosedReason.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datReviewReason.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datReviewReason.Post
    else
      datReviewReason.Cancel;
  end;
end;

procedure TfrmReviewClosedReason.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmReviewClosedReason.FormShow(Sender: TObject);
begin
  inherited;
  datReviewReason.Close;
  datReviewReason.Open;
end;

end.


