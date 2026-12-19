unit ufrmFieldMeasureRequired;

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
  TfrmFieldMeasureRequired = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    dsFieldMeasure: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    datFieldMeasure: TADODataSet;
    tvFieldMeasure: TcxGridDBTableView;
    lvFieldMeasure: TcxGridLevel;
    grdFieldMeasure: TcxGrid;
    tvFieldMeasureID: TcxGridDBColumn;
    tvFieldMeasureDescription: TcxGridDBColumn;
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
  frmFieldMeasureRequired: TfrmFieldMeasureRequired;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmFieldMeasureRequired.acCancelExecute(Sender: TObject);
begin
  datFieldMeasure.Cancel;
end;

procedure TfrmFieldMeasureRequired.acSaveExecute(Sender: TObject);
begin
  if datFieldMeasure.State in [dsEdit, dsInsert] then datFieldMeasure.Post;
end;

procedure TfrmFieldMeasureRequired.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datFieldMeasure.Active and (datFieldMeasure.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmFieldMeasureRequired.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datFieldMeasure.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datFieldMeasure.Post
    else
      datFieldMeasure.Cancel;
  end;
end;

procedure TfrmFieldMeasureRequired.FormShow(Sender: TObject);
begin
  datFieldMeasure.Close;
  datFieldMeasure.Open();
end;

end.
