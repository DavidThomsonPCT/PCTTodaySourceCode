unit ufrmMerchandizingOpportunities;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox;

type
  TfrmMerchandizingOpportunities = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvLookups: TcxGridDBTableView;
    lvLookups: TcxGridLevel;
    grdLookups: TcxGrid;
    datMerchandizingOpportunities: TFDQuery;
    dsMerchandizingOpportunities: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMerchandizingOpportunities: TfrmMerchandizingOpportunities;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments;

procedure TfrmMerchandizingOpportunities.acCancelExecute(Sender: TObject);
begin
  datMerchandizingOpportunities.Cancel;
end;

procedure TfrmMerchandizingOpportunities.acSaveExecute(Sender: TObject);
begin
  if datMerchandizingOpportunities.State in [dsEdit, dsInsert] then datMerchandizingOpportunities.Post;
end;

procedure TfrmMerchandizingOpportunities.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datMerchandizingOpportunities.Active) and (datMerchandizingOpportunities.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmMerchandizingOpportunities.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datMerchandizingOpportunities.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datMerchandizingOpportunities.Post
    else
      datMerchandizingOpportunities.Cancel;
  end;
end;

procedure TfrmMerchandizingOpportunities.FormShow(Sender: TObject);
begin
  datMerchandizingOpportunities.Close;
  datMerchandizingOpportunities.Open();
end;

end.
