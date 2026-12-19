unit ufrmLeadRequirements;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, System.ImageList, Vcl.ImgList,
  System.Actions, Vcl.ActnList, cxCurrencyEdit, cxTextEdit, System.UITypes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmLeadRequirements = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    imgList: TImageList;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    dsRequirements: TDataSource;
    tvID: TcxGridDBColumn;
    tvRequirement: TcxGridDBColumn;
    datRequirements: TFDQuery;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLeadRequirements: TfrmLeadRequirements;

implementation

{$R *.dfm}

uses udmAccountManager;

procedure TfrmLeadRequirements.acCancelExecute(Sender: TObject);
begin
  datRequirements.Cancel;
end;

procedure TfrmLeadRequirements.acSaveExecute(Sender: TObject);
begin
  if datRequirements.State in [dsEdit, dsInsert] then datRequirements.Post;
end;

procedure TfrmLeadRequirements.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=  datRequirements.Active and (datRequirements.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmLeadRequirements.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datRequirements.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datRequirements.Post;
    end;
  end;
end;

end.
