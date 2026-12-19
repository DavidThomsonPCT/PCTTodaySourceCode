unit ufrmLinkLead;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxCalendar, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.Actions, Vcl.ActnList;

type
  TfrmLinkLead = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    gvLinkLead: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvLinkLeadLead_Number: TcxGridDBColumn;
    gvLinkLeadLogin_Date: TcxGridDBColumn;
    gvLinkLeadCustomer_Name: TcxGridDBColumn;
    gvLinkLeadContractor: TcxGridDBColumn;
    gvLinkLeadJob_Name: TcxGridDBColumn;
    gvLinkLeadCity: TcxGridDBColumn;
    gvLinkLeadAssigned_Sales_Person: TcxGridDBColumn;
    gvLinkLeadLead_Provider: TcxGridDBColumn;
    gvLinkLeadLead_Type: TcxGridDBColumn;
    gvLinkLeadLead_Category: TcxGridDBColumn;
    gvLinkLeadLead_Source: TcxGridDBColumn;
    gvLinkLeadProject_Type: TcxGridDBColumn;
    gvLinkLeadStreet_Num: TcxGridDBColumn;
    gvLinkLeadStreet_Name: TcxGridDBColumn;
    gvLinkLeadCustomerType: TcxGridDBColumn;
    gvLinkLeadContractorID: TcxGridDBColumn;
    dsLinkLead: TDataSource;
    qryLinkLead: TFDQuery;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sSelectedDashboardUser, sLeadID, sLeadType, sLeadProvider, sLeadCategory, sLeadSource : String;
  end;

var
  frmLinkLead: TfrmLinkLead;

implementation

uses udmPctToday, ufrmJobNumRequest;

{$R *.dfm}

procedure TfrmLinkLead.acCancelExecute(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmLinkLead.acSaveExecute(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;

  iRecordID     := gvLinkLead.Controller.SelectedRecords[0].RecordIndex;
  sLeadID       := gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadLead_Number.Index);
  sLeadProvider := gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadLead_Provider.Index);
  sLeadType     := gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadLead_Type.Index);
  sLeadCategory := gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadLead_Category.Index);
  sLeadSource   := gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadLead_Source.Index);

  with frmJobNumRequest do
  begin
    sLeadID       := self.sLeadID;
    sLeadProvider := self.sLeadProvider;
    sLeadType     := self.sLeadType;
    sLeadCategory := self.sLeadCategory;
    sLeadSource   := self.sLeadSource;
    cbContractorLookup.EditingText := VarNullToString(gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadContractor.Index));
    edJobName.Editingtext := VarNullToString(gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadJob_Name.Index));
    cbJobLocation.EditingText := VarNullToString(gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadCity.Index));
    edStreetNum.EditingText := VarNullToString(gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadStreet_Num.Index));
    edStreetName.EditingText := VarNullToString(gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadStreet_Name.Index));
    cbProjectType.EditingText := VarNullToString(gvLinkLead.DataController.GetValue(iRecordID, gvLinkLeadProject_Type.Index));
  end;
  Close;
end;

procedure TfrmLinkLead.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;
end;

procedure TfrmLinkLead.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  qryLinkLead.Close;
  qryLinkLead.ParamByName('AssignedSalesPerson').AsString := sSelectedDashboardUser;
  qryLinkLead.Open();
end;

end.
