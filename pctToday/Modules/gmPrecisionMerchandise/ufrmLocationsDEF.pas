unit ufrmLocationsDEF;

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
  TfrmLocationsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsLocations: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlPrecisionMerchandiseFD: TJvCaptionPanel;
    datLocations: TFDQuery;
    tvLocations: TcxGridDBTableView;
    lvLocations: TcxGridLevel;
    grdLocations: TcxGrid;
    tvLocationsID: TcxGridDBColumn;
    tvLocationsDescription: TcxGridDBColumn;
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
  frmLocationsDEF: TfrmLocationsDEF;

implementation

uses udmPrecisionMerchandise, ufrmPrecisionMerchandise;

{$R *.dfm}

procedure TfrmLocationsDEF.acCancelExecute(Sender: TObject);
begin
  datLocations.Cancel;
end;

procedure TfrmLocationsDEF.acNewExecute(Sender: TObject);
begin
  if datLocations.State in [dsEdit, dsInsert] then datLocations.Post;
  datLocations.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmLocationsDEF.acSaveExecute(Sender: TObject);
begin
  if datLocations.State in [dsEdit, dsInsert] then datLocations.Post;
end;

procedure TfrmLocationsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datLocations.Active and (datLocations.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmLocationsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datLocations.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datLocations.Post
    else
      datLocations.Cancel;
  end;
end;

procedure TfrmLocationsDEF.FormShow(Sender: TObject);
begin
  datLocations.Close;
  datLocations.Open();
end;

end.


