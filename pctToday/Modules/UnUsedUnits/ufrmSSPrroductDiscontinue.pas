unit ufrmSSPrroductDiscontinue;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxDropDownEdit, cxCalendar, cxMaskEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox;

type
  TfrmSSPrroductDiscontinue = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryReason: TFDQuery;
    dsReason: TDataSource;
    datProducts: TFDQuery;
    dsProducts: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    edtProductName: TcxDBTextEdit;
    edtVendor: TcxDBTextEdit;
    edtMaterialType: TcxDBTextEdit;
    edtPatternType: TcxDBTextEdit;
    edtBookMatch: TcxDBTextEdit;
    edtDimension: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    Label11: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    edtDiscontinuedBy: TcxDBTextEdit;
    cbDiscontinuedReasonID: TcxDBLookupComboBox;
    edtDiscontinued: TcxDBDateEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSSPrroductDiscontinue: TfrmSSPrroductDiscontinue;

implementation

{$R *.dfm}

uses udmSSProducts;

end.
