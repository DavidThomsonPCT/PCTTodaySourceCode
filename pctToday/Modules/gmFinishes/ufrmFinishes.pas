unit ufrmFinishes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, ActnList, DBClient, Provider, ADODB, StdCtrls,
  ToolWin, cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.UITypes, udmFinishes,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFinishes = class(TPCTSecureForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    dsFinishes: TDataSource;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    acDelete: TAction;
    pmFinishes: TPopupMenu;
    WoodType1: TMenuItem;
    FinishType1: TMenuItem;
    FinishColor1: TMenuItem;
    dsFinishType: TDataSource;
    dsFinishColor: TDataSource;
    dsWoodType: TDataSource;
    pnlMain: TPanel;
    grdFinishes: TcxGrid;
    tvFinishes: TcxGridDBTableView;
    tvFinishesFinishesID: TcxGridDBColumn;
    tvFinishesWoodType: TcxGridDBColumn;
    tvFinishesFinishType: TcxGridDBColumn;
    tvFinishesFinishColor: TcxGridDBColumn;
    lvFinishes: TcxGridLevel;
    btnWoodTypes: TButton;
    btnFinishTypes: TButton;
    Button1: TButton;
    tvFinishesWoodTypeID: TcxGridDBColumn;
    tvFinishesFinishTypeID: TcxGridDBColumn;
    tvFinishesFinishColorID: TcxGridDBColumn;
    qryWoodType: TFDQuery;
    qryFinishType: TFDQuery;
    qryFinishColor: TFDQuery;
    datFinishes: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure tvFinishesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnWoodTypesClick(Sender: TObject);
    procedure btnFinishTypesClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);

  private
    { Private declarations }
    procedure OpenDataSets;
    procedure PostChanges;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
  end;

var
  frmFinishes: TfrmFinishes;

implementation

uses uGasBinder, ufrmWoodType, ufrmFinishType, ufrmFinishColor;

{$R *.dfm}

procedure TfrmFinishes.acNewExecute(Sender: TObject);
begin
  inherited;
  if datFinishes.State in [dsEdit, dsInsert] then datFinishes.Post;
  datFinishes.Append;
end;

procedure TfrmFinishes.acPostExecute(Sender: TObject);
begin
  inherited;
  if datFinishes.State in [dsEdit, dsInsert] then datFinishes.Post;
end;

procedure TfrmFinishes.acCancelExecute(Sender: TObject);
begin
  inherited;
  datFinishes.Cancel;
end;

procedure TfrmFinishes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if datFinishes.Active then
  begin
    acCancel.Enabled := (datFinishes.State in dsEditModes);
    acPost.Enabled := (datFinishes.State in dsEditModes);
  end;
end;

procedure TfrmFinishes.btnFinishTypesClick(Sender: TObject);
var
  frmFinishType: TfrmFinishType;
begin
  inherited;
  PostChanges;
  frmFinishType := TfrmFinishType.Create(self);
  try
    frmFinishType.dmFinishes := dmFinishes;
    frmFinishType.ShowModal;
  finally
    frmFinishType.Release;
  end;
  OpenDataSets;
end;

procedure TfrmFinishes.btnWoodTypesClick(Sender: TObject);
var
  frmWoodType: TfrmWoodType;
begin
  inherited;
  PostChanges;
  frmWoodType := TfrmWoodType.Create(Self);
  try
    frmWoodType.dmFinishes := dmFinishes;
    frmWoodType.ShowModal;
  finally
    frmWoodType.Release;
  end;
  OpenDataSets;
end;

procedure TfrmFinishes.Button1Click(Sender: TObject);
var
  frmFinishColor: TfrmFinishColor;
begin
  inherited;
  PostChanges;
  frmFinishColor := TfrmFinishColor.Create(Self);
  try
    frmFinishColor.dmFinishes := dmFinishes;
    frmFinishColor.ShowModal;
  finally
    frmFinishColor.Release;
  end;
  OpenDataSets;
end;

constructor TfrmFinishes.Create(AOwner: TComponent);
begin
  inherited;
  dmFinishes := TdmFinishes.Create(Self);
end;

procedure TfrmFinishes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  PostChanges;
end;

procedure TfrmFinishes.FormCreate(Sender: TObject);
begin
  FormRev := '1.0h';
  inherited;
end;

procedure TfrmFinishes.FormShow(Sender: TObject);
begin
  inherited;
  OpenDataSets;
end;

procedure TfrmFinishes.OpenDataSets;
begin
  qryWoodType.Close;
  qryWoodType.Open;

  qryFinishType.Close;
  qryFinishType.Open;

  qryFinishColor.Close;
  qryFinishColor.Open;

  datFinishes.Close;
  datFinishes.Open;
end;

procedure TfrmFinishes.PostChanges;
begin
  if datFinishes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datFinishes.Post
    else
      datFinishes.Cancel;
  end;
end;

procedure TfrmFinishes.tvFinishesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
