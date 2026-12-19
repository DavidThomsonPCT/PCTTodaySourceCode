unit ufrmPurposeProcess;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxRichEdit, cxDBRichEdit,
  cxTextEdit, cxDBEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.Actions, Vcl.ActnList, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.AppEvnts, cxClasses, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxExtDBEditorLnks, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPSContainerLnk;

type
  TfrmPurposeProcess = class(TPCTSecureForm)
    datPP: TFDQuery;
    dsPP: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    PopupMenu1: TPopupMenu;
    Save1: TMenuItem;
    Cancel1: TMenuItem;
    N1: TMenuItem;
    New1: TMenuItem;
    N3: TMenuItem;
    AllRecords1: TMenuItem;
    pnlApplicationInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edtAppID: TcxDBTextEdit;
    edtFormID: TcxDBTextEdit;
    Splitter1: TSplitter;
    pnlPurpose: TJvCaptionPanel;
    rePurpose: TcxDBRichEdit;
    Splitter2: TSplitter;
    pnlProcess: TJvCaptionPanel;
    reProcess: TcxDBRichEdit;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    Print1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure AllRecords1Click(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure rePurposeDblClick(Sender: TObject);
    procedure reProcessDblClick(Sender: TObject);
    procedure Print1Click(Sender: TObject);

  private
    FUserID: String;
    FAppID: String;
    FFormID: String;
    procedure SetAppID(const Value: String);
    procedure SetFormID(const Value: String);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property AppID: String read FAppID write SetAppID;
    property FormID: String read FFormID write SetFormID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmPurposeProcess: TfrmPurposeProcess;

implementation

uses uGasBinder, udmPurposeProcess, ufrmRichEditor, ufrmAllRecords;

{$R *.dfm}

procedure TfrmPurposeProcess.acCancelExecute(Sender: TObject);
begin
  inherited;
  datPP.Cancel;
end;

procedure TfrmPurposeProcess.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datPP.State in [dsEdit, dsinsert] then datPP.Post;
end;

procedure TfrmPurposeProcess.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datPP.Active and (datPP.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPurposeProcess.AllRecords1Click(Sender: TObject);
var
  frmAllRecords: TfrmAllRecords;
begin
  inherited;
  frmAllRecords := TfrmAllRecords.Create(Self);
  try
    frmAllRecords.ShowModal;
  finally
    frmAllRecords.Release;
  end;
end;

procedure TfrmPurposeProcess.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
end;

procedure TfrmPurposeProcess.FormShow(Sender: TObject);
var
  I : integer;
begin
  inherited;
  if (ParamCount > 0) then
  begin
    for I := 0 to ParamCount do
    begin
      if (ContainsText(ParamStr(i),'AppID')) then
        FAppID := ReverseString(Copy(ReverseString(ParamStr(i)),1,Pos('=',ReverseString(ParamStr(i)))-1));

      if (ContainsText(ParamStr(i),'FormID')) then
        FFormID := ReverseString(Copy(ReverseString(ParamStr(i)),1,Pos('=',ReverseString(ParamStr(i)))-1));
    end;
  end;

  datPP.Close;
  datPP.ParamByName('AppID').AsString := FAppID;
  datPP.ParamByName('FormID').AsString := FFormID;
  datPP.Open;
  if datPP.RecordCount = 0 then datPP.Insert;
end;

procedure TfrmPurposeProcess.Print1Click(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(True, nil);
end;

procedure TfrmPurposeProcess.reProcessDblClick(Sender: TObject);
var
  mem: TMemoryStream;
  frmRichEditor: TfrmRichEditor;
begin
  inherited;
  mem := TMemoryStream.Create;
  mem.Position := 0;
  reProcess.Lines.SaveToStream(mem);

  frmRichEditor := TfrmRichEditor.Create(mem, 'Purpose');
  try
    frmRichEditor.ShowModal;
  finally
    frmRichEditor.ReturnStream.Position := 0;
    reProcess.Lines.LoadFromStream(frmRichEditor.ReturnStream);
    frmRichEditor.Release;
    mem.Free;
  end;
end;

procedure TfrmPurposeProcess.rePurposeDblClick(Sender: TObject);
var
  mem: TMemoryStream;
  frmRichEditor: TfrmRichEditor;
begin
  inherited;
  mem := TMemoryStream.Create;
  mem.Position := 0;
  rePurpose.Lines.SaveToStream(mem);

  frmRichEditor := TfrmRichEditor.Create(mem, 'Purpose');
  try
    frmRichEditor.ShowModal;
  finally
    frmRichEditor.ReturnStream.Position := 0;
    rePurpose.Lines.LoadFromStream(frmRichEditor.ReturnStream);
    frmRichEditor.Release;
    mem.Free;
  end;
end;

procedure TfrmPurposeProcess.SetAppID(const Value: String);
begin
  FAppID := Value;
end;

procedure TfrmPurposeProcess.SetFormID(const Value: String);
begin
  FFormID := Value;
end;

procedure TfrmPurposeProcess.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.

