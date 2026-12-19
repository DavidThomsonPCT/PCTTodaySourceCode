unit ufrmTaskDescriptions;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxUIAClasses;

type
  TfrmTaskDescriptions = class(TForm)
    qryTasks: TFDQuery;
    dsTasks: TDataSource;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    tvTasksID: TcxGridDBColumn;
    tvTasksDescription: TcxGridDBColumn;
    tvTasksUOMDescription: TcxGridDBColumn;
    tvTasksActive: TcxGridDBColumn;
    tvTasksUOM: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTaskDescriptions: TfrmTaskDescriptions;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmTaskDescriptions.FormShow(Sender: TObject);
begin
  qryTasks.Close;
  qryTasks.Open();
end;

end.
