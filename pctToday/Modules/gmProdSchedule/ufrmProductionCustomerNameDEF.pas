unit ufrmProductionCustomerNameDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProductionCustomerNameDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    tvName: TcxGridDBTableView;
    lvName: TcxGridLevel;
    grdName: TcxGrid;
    dsName: TDataSource;
    tvNameID: TcxGridDBColumn;
    tvNameName: TcxGridDBColumn;
    datName: TADODataSet;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvNameCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProductionCustomerNameDEF: TfrmProductionCustomerNameDEF;

implementation

uses udmProdSchedule;

{$R *.dfm}

procedure TfrmProductionCustomerNameDEF.acCancelExecute(Sender: TObject);
begin
  datName.Cancel;
end;

procedure TfrmProductionCustomerNameDEF.acNewExecute(Sender: TObject);
begin
  if datName.State in [dsEdit, dsInsert] then datName.Post;
  datName.Append;
end;

procedure TfrmProductionCustomerNameDEF.acPostExecute(Sender: TObject);
begin
  if datName.State in [dsEdit, dsInsert] then datName.Post;
  datName.Close;
  datName.Open;
end;

procedure TfrmProductionCustomerNameDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datName.Active and (datName.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

procedure TfrmProductionCustomerNameDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datName.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datName.Post
    else
      datName.Cancel;
  end;
end;

procedure TfrmProductionCustomerNameDEF.FormShow(Sender: TObject);
begin
  datName.Close;
  datName.Open;
end;

procedure TfrmProductionCustomerNameDEF.tvNameCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
