unit ufrmJobRoomTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.StdCtrls, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxMaskEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMemo,
  cxTextEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxCurrencyEdit, cxLabel;

type
  TfrmJobRoomTasks = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    pnlJobInfo: TJvCaptionPanel;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblcontractor: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    edtJobLocation: TcxDBTextEdit;
    edState: TcxDBTextEdit;
    edZip: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    mDeliveryNotes: TcxDBMemo;
    edtJobName: TcxDBTextEdit;
    edtProjectID: TcxDBLookupComboBox;
    GroupBox1: TGroupBox;
    Label7: TLabel;
    Label68: TLabel;
    edtCommitted_Delivery_Date: TcxDBDateEdit;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    btnCalendarView: TButton;
    Button1: TButton;
    Label6: TLabel;
    edtSalesInitial: TcxDBTextEdit;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmJobRoomTasks: TfrmJobRoomTasks;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

end.
