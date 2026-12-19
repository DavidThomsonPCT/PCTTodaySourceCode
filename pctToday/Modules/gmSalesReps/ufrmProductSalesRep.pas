unit ufrmProductSalesRep;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit, cxImageComboBox,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmProductSalesRep = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    datProductSalesRep: TADODataSet;
    dsProductSalesRep: TDataSource;
    acNew: TAction;
    tvReps: TcxGridDBTableView;
    lvReps: TcxGridLevel;
    grdReps: TcxGrid;
    tvRepsID: TcxGridDBColumn;
    tvRepsUserID: TcxGridDBColumn;
    tvRepsSalesRep: TcxGridDBColumn;
    tvRepsActive: TcxGridDBColumn;
    tvRepsProductLines: TcxGridDBColumn;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProductSalesRep: TfrmProductSalesRep;

implementation

{$R *.dfm}

uses udmSalesReps;

procedure TfrmProductSalesRep.acCancelExecute(Sender: TObject);
begin
  datProductSalesRep.Cancel;
end;

procedure TfrmProductSalesRep.acNewExecute(Sender: TObject);
begin
  if datProductSalesRep.State in [dsEdit, dsInsert] then datProductSalesRep.Post;
  datProductSalesRep.Insert;
end;

procedure TfrmProductSalesRep.acSaveExecute(Sender: TObject);
begin
  if datProductSalesRep.State in [dsEdit, dsInsert] then datProductSalesRep.Post;
end;

procedure TfrmProductSalesRep.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProductSalesRep.Active and (datProductSalesRep.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProductSalesRep.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProductSalesRep.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProductSalesRep.Post;
  end;
end;

procedure TfrmProductSalesRep.FormShow(Sender: TObject);
begin
  datProductSalesRep.Close;
  datProductSalesRep.Open;
end;

end.
