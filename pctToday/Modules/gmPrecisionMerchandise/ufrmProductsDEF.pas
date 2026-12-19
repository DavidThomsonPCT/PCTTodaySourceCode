unit ufrmProductsDEF;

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
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmProductsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsProducts: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlPrecisionMerchandiseFD: TJvCaptionPanel;
    datProducts: TFDQuery;
    tvProducts: TcxGridDBTableView;
    lvProducts: TcxGridLevel;
    grdProducts: TcxGrid;
    tvProductsID: TcxGridDBColumn;
    tvProductsDescription: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductsDEF: TfrmProductsDEF;

implementation

uses udmPrecisionMerchandise, ufrmPrecisionMerchandise;

{$R *.dfm}

procedure TfrmProductsDEF.acCancelExecute(Sender: TObject);
begin
  datProducts.Cancel;
end;

procedure TfrmProductsDEF.acNewExecute(Sender: TObject);
begin
  if datProducts.State in [dsEdit, dsInsert] then datProducts.Post;
  datProducts.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmProductsDEF.acSaveExecute(Sender: TObject);
begin
  if datProducts.State in [dsEdit, dsInsert] then datProducts.Post;
end;

procedure TfrmProductsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProducts.Active and (datProducts.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProductsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProducts.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datProducts.Post
    else
      datProducts.Cancel;
  end;
end;

procedure TfrmProductsDEF.FormShow(Sender: TObject);
begin
  datProducts.Close;
  datProducts.Open();
end;

end.


