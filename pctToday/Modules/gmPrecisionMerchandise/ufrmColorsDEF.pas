unit ufrmColorsDEF;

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
  TfrmColorsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsColors: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlPrecisionMerchandiseFD: TJvCaptionPanel;
    datColors: TFDQuery;
    tvColors: TcxGridDBTableView;
    lvColors: TcxGridLevel;
    grdColors: TcxGrid;
    tvColorsID: TcxGridDBColumn;
    tvColorsDescription: TcxGridDBColumn;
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
  frmColorsDEF: TfrmColorsDEF;

implementation

uses udmPrecisionMerchandise, ufrmPrecisionMerchandise;

{$R *.dfm}

procedure TfrmColorsDEF.acCancelExecute(Sender: TObject);
begin
  datColors.Cancel;
end;

procedure TfrmColorsDEF.acNewExecute(Sender: TObject);
begin
  if datColors.State in [dsEdit, dsInsert] then datColors.Post;
  datColors.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmColorsDEF.acSaveExecute(Sender: TObject);
begin
  if datColors.State in [dsEdit, dsInsert] then datColors.Post;
end;

procedure TfrmColorsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datColors.Active and (datColors.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmColorsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datColors.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datColors.Post
    else
      datColors.Cancel;
  end;
end;

procedure TfrmColorsDEF.FormShow(Sender: TObject);
begin
  datColors.Close;
  datColors.Open();
end;

end.


