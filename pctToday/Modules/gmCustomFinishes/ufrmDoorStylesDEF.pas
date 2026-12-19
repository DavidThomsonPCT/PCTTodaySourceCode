unit ufrmDoorStylesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Menus, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxDBData,
  cxCurrencyEdit, cxDBLookupComboBox, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, System.UITypes;

type
  TfrmDoorStylesDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    DoorCategories1: TMenuItem;
    datDoorStyles: TFDQuery;
    dsDoorStyles: TDataSource;
    qryDCs: TFDQuery;
    dsDCs: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    tvStyles: TcxGridDBTableView;
    lvStyles: TcxGridLevel;
    grdStyles: TcxGrid;
    tvStylesOPID: TcxGridDBColumn;
    tvStylesDoorConstructionID: TcxGridDBColumn;
    tvStylesOutsideEdgeID: TcxGridDBColumn;
    tvStylesInsideEdgeID: TcxGridDBColumn;
    tvStylesAppliedMoldingID: TcxGridDBColumn;
    tvStylesPanelDetailID: TcxGridDBColumn;
    tvStylesPanelEndID: TcxGridDBColumn;
    tvStylesVBBPanelID: TcxGridDBColumn;
    tvStylesTerminology: TcxGridDBColumn;
    tvStylesDiscontinued: TcxGridDBColumn;
    qryOE: TFDQuery;
    dsOE: TDataSource;
    qryIE: TFDQuery;
    dsIE: TDataSource;
    qryAM: TFDQuery;
    dsAM: TDataSource;
    qryPD: TFDQuery;
    dsPD: TDataSource;
    qryPE: TFDQuery;
    dsPE: TDataSource;
    qryVB: TFDQuery;
    dsVB: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure DoorCategories1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoorStylesDEF: TfrmDoorStylesDEF;

implementation

{$R *.dfm}

uses udmCustomFinishes, ufrmDoorCategoriesDEF;

procedure TfrmDoorStylesDEF.acCancelExecute(Sender: TObject);
begin
  datDoorStyles.Cancel;
end;

procedure TfrmDoorStylesDEF.acSaveExecute(Sender: TObject);
begin
  if datDoorStyles.State in dsEditModes then datDoorStyles.Post;
end;

procedure TfrmDoorStylesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datDoorStyles.Active and (datDoorStyles.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmDoorStylesDEF.DoorCategories1Click(Sender: TObject);
var
  frmDoorCategoriesDEF: TfrmDoorCategoriesDEF;
begin
  frmDoorCategoriesDEF := TfrmDoorCategoriesDEF.Create(self);
  try
    frmDoorCategoriesDEF.ShowModal;
  finally
    frmDoorCategoriesDEF.Release;
    for var i := 0 to Componentcount - 1 do
    begin
      if (components[i] is TFDQuery) then
      begin
        if TFDQuery(components[i]).Active = False then TFDQuery(components[i]).Active := True;
      end;
    end;

  end;
end;

procedure TfrmDoorStylesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datDoorStyles.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDoorStyles.Post
    else
      datDoorStyles.Cancel;
  end;
end;

procedure TfrmDoorStylesDEF.FormShow(Sender: TObject);
begin
  for var i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if TFDQuery(components[i]).Active = False then TFDQuery(components[i]).Active := True;
    end;
  end;
end;

end.
