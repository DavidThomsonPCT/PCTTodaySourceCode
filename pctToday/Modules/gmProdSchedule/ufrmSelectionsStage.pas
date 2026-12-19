unit ufrmSelectionsStage;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxCurrencyEdit, cxDBEdit, cxLabel, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Data.Win.ADODB, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, System.UITypes, dxUIAClasses;

type
  TfrmSelectionsStage = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    dsStages: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    datStages: TADODataSet;
    tvStages: TcxGridDBTableView;
    lvStages: TcxGridLevel;
    grdStages: TcxGrid;
    tvStagesID: TcxGridDBColumn;
    tvStagesDescription: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSelectionsStage: TfrmSelectionsStage;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmSelectionsStage.acCancelExecute(Sender: TObject);
begin
  datStages.Cancel;
end;

procedure TfrmSelectionsStage.acSaveExecute(Sender: TObject);
begin
  if datStages.State in [dsEdit, dsInsert] then datStages.Post;
end;

procedure TfrmSelectionsStage.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datStages.Active and (datStages.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSelectionsStage.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datStages.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datStages.Post
    else
      datStages.Cancel;
  end;
end;

procedure TfrmSelectionsStage.FormShow(Sender: TObject);
begin
  datStages.Close;
  datStages.Open();
end;

end.
