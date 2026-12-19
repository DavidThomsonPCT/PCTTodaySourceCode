unit ufrmDateVariables;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmDateVariables = class(TPCTSecureForm)
    cxGrid1: TcxGrid;
    gvDateVariables: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    gvDateVariablesID: TcxGridDBColumn;
    gvDateVariablesYellow: TcxGridDBColumn;
    gvDateVariablesOrange: TcxGridDBColumn;
    gvDateVariablesRed: TcxGridDBColumn;
    gvDateVariablesGridField: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDateVariables: TfrmDateVariables;

implementation
uses udmProdSchedule, ufrmProdSchedule;

{$R *.dfm}

procedure TfrmDateVariables.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmDateVariables.FormShow(Sender: TObject);
begin
  inherited;
  with dmProdSchedule.qryVar do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Date_Variables ');
    Open;
  end;
end;

end.
