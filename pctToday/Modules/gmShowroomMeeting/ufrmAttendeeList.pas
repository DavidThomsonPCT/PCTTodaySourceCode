unit ufrmAttendeeList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Data.Win.ADODB, Vcl.StdCtrls, Vcl.ExtCtrls, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmAttendeeList = class(TForm)
    dsAttendeeList: TDataSource;
    pnlMain: TPanel;
    pnlBottom: TPanel;
    grdAttendeeList: TcxGrid;
    tvAttendeeList: TcxGridDBTableView;
    tvAttendeeListID: TcxGridDBColumn;
    tvAttendeeListContractorID: TcxGridDBColumn;
    tvAttendeeListVendorID: TcxGridDBColumn;
    tvAttendeeListJobNumber: TcxGridDBColumn;
    tvAttendeeListName: TcxGridDBColumn;
    tvAttendeeListContact_Type: TcxGridDBColumn;
    tvAttendeeListTrade: TcxGridDBColumn;
    tvAttendeeListCompany_Name: TcxGridDBColumn;
    tvAttendeeListSalutation: TcxGridDBColumn;
    tvAttendeeListFirst_Name: TcxGridDBColumn;
    tvAttendeeListLast_Name: TcxGridDBColumn;
    tvAttendeeListTitle: TcxGridDBColumn;
    tvAttendeeListCustomer_Type: TcxGridDBColumn;
    tvAttendeeListPhone: TcxGridDBColumn;
    tvAttendeeListPhone_ext: TcxGridDBColumn;
    tvAttendeeListCell: TcxGridDBColumn;
    tvAttendeeListHomePhone: TcxGridDBColumn;
    tvAttendeeListFax: TcxGridDBColumn;
    tvAttendeeListEmail: TcxGridDBColumn;
    tvAttendeeListStreet_Number: TcxGridDBColumn;
    tvAttendeeListStreet_Name: TcxGridDBColumn;
    tvAttendeeListAddress2: TcxGridDBColumn;
    tvAttendeeListCity: TcxGridDBColumn;
    tvAttendeeListState: TcxGridDBColumn;
    tvAttendeeListZip: TcxGridDBColumn;
    tvAttendeeListLogin_Date: TcxGridDBColumn;
    tvAttendeeListLogin_By: TcxGridDBColumn;
    tvAttendeeListStage: TcxGridDBColumn;
    tvAttendeeListCloseBy: TcxGridDBColumn;
    tvAttendeeListCloseDate: TcxGridDBColumn;
    tvAttendeeListCloseMemo: TcxGridDBColumn;
    lvAttendeeList: TcxGridLevel;
    btnOK: TButton;
    btnCancel: TButton;
    UpdMeetinAttendees: TFDCommand;
    qryAttendeeList: TFDQuery;
    procedure tvAttendeeListEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    FContractorID: integer;
    FArchitectID: integer;
    FJobNumber: integer;
    FDesignerID: integer;
    FShowroomMeetingID: integer;
    FApplianceSpecialist: boolean;
    FDesignSpecialist: boolean;
    FSolidSurfaceSpecialist: boolean;
    FWindowSpecialist: boolean;
    FFloorSpecialist: boolean;
    FCabinetSpecialist: boolean;
    FJobID: integer;
    procedure SetContractorID(const Value: integer);
    procedure SetArchitectID(const Value: integer);
    procedure SetDesignerID(const Value: integer);
    procedure SetJobNumber(const Value: integer);
    { Private declarations }
    procedure GetAttendeeList(const aContractorID, aArchitectID, aDesignerID
      , aJobNumber, aJobID: integer; aCabinetSpecialist, aApplianceSpecialist,
      aSolidSurfaceSpecialist, aFloorSpecialist, aDesignSpecialist,
      aWindowSpecialist: boolean);
    procedure SetShowroomMeetingID(const Value: integer);
    procedure SetApplianceSpecialist(const Value: boolean);
    procedure SetDesignSpecialist(const Value: boolean);
    procedure SetFloorSpecialist(const Value: boolean);
    procedure SetSolidSurfaceSpecialist(const Value: boolean);
    procedure SetWindowSpecialist(const Value: boolean);
    procedure SetCabinetSpecialist(const Value: boolean);
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property JobNumber: integer read FJobNumber write SetJobNumber;
    property ShowroomMeetingID: integer read FShowroomMeetingID write SetShowroomMeetingID;
    property ContractorID: integer read FContractorID write SetContractorID;
    property ArchitectID: integer read FArchitectID write SetArchitectID;
    property DesignerID: integer read FDesignerID write SetDesignerID;
    property CabinetSpecialist: boolean read FCabinetSpecialist write SetCabinetSpecialist;
    property ApplianceSpecialist: boolean read FApplianceSpecialist write SetApplianceSpecialist;
    property SolidSurfaceSpecialist: boolean read FSolidSurfaceSpecialist write SetSolidSurfaceSpecialist;
    property FloorSpecialist: boolean read FFloorSpecialist write SetFloorSpecialist;
    property DesignSpecialist: boolean read FDesignSpecialist write SetDesignSpecialist;
    property WindowSpecialist: boolean read FWindowSpecialist write SetWindowSpecialist;
  end;

var
  frmAttendeeList: TfrmAttendeeList;

implementation

{$R *.dfm}

uses udmShowroomMeeting;


procedure TfrmAttendeeList.btnOKClick(Sender: TObject);
var
  i, iRecordID : integer;
  sFirstName, sLastName, sEmail, sTelephone, sTitle, sContactID: String;
begin
  for i := 0 to tvAttendeeList.Controller.SelectedRecordCount - 1 do
  begin
    iRecordID := tvAttendeeList.Controller.SelectedRecords[i].RecordIndex; // it fails here when i = 52
    sFirstName := VarToStr(tvAttendeeList.DataController.GetValue(iRecordID, tvAttendeeListFirst_Name.Index));
    sLastName := VarToStr(tvAttendeeList.DataController.GetValue(iRecordID, tvAttendeeListLast_Name.Index));
    sEmail := VarToStr(tvAttendeeList.DataController.GetValue(iRecordID, tvAttendeeListEmail.Index));
    sTelephone := VarToStr(tvAttendeeList.DataController.GetValue(iRecordID, tvAttendeeListphone.Index));
    sTitle := VarToStr(tvAttendeeList.DataController.GetValue(iRecordID, tvAttendeeListTitle.Index));
    sContactID := VarToStr(tvAttendeeList.DataController.GetValue(iRecordID, tvAttendeeListID.Index));

    UpdMeetinAttendees.ParamByName('ShowroomMeetingID').Value := FShowroomMeetingID;
    UpdMeetinAttendees.ParamByName('FirstName').Value := sFirstName;
    UpdMeetinAttendees.ParamByName('LastName').Value := sLastName;
    UpdMeetinAttendees.ParamByName('Email').Value := sEmail;
    UpdMeetinAttendees.ParamByName('Telephone').Value := sTelephone;
    UpdMeetinAttendees.ParamByName('Title').Value := sTitle;
    UpdMeetinAttendees.ParamByName('ContactID').Value := sContactID;
    UpdMeetinAttendees.Execute;
  end;
  Close;
end;

procedure TfrmAttendeeList.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmAttendeeList.FormShow(Sender: TObject);
begin
  GetAttendeeList(FContractorID, FArchitectID, FDesignerID, FJobNumber, FJobID,
    FCabinetSpecialist, FApplianceSpecialist, FSolidSurfaceSpecialist,
    FFloorSpecialist, FDesignSpecialist, FWindowSpecialist);
end;

procedure TfrmAttendeeList.GetAttendeeList(const aContractorID, aArchitectID,
  aDesignerID, aJobNumber, aJobID: integer; aCabinetSpecialist, aApplianceSpecialist,
  aSolidSurfaceSpecialist, aFloorSpecialist, aDesignSpecialist,
  aWindowSpecialist: boolean);
begin
  qryAttendeeList.Close;
  qryAttendeeList.ParamByName('ContractorID').Value := aContractorID;
  qryAttendeeList.ParamByName('ArchitectID').Value := aArchitectID;
  qryAttendeeList.ParamByName('DesignerID').Value := aDesignerID;
  qryAttendeeList.ParamByName('JobNumber').Value := aJobNumber;
  qryAttendeeList.ParamByName('JobID').Value := aJobID;
  qryAttendeeList.ParamByName('CabinetSpecialist').Value := aCabinetSpecialist;
  qryAttendeeList.ParamByName('ApplianceSpecialist').Value := aApplianceSpecialist;
  qryAttendeeList.ParamByName('SolidSurfaceSpecialist').Value := aSolidSurfaceSpecialist;
  qryAttendeeList.ParamByName('FloorSpecialist').Value := aFloorSpecialist;
  qryAttendeeList.ParamByName('DesignSpecialist').Value := aDesignSpecialist;
  qryAttendeeList.ParamByName('WindowSpecialist').Value := aWindowSpecialist;
  qryAttendeeList.Open;
end;

procedure TfrmAttendeeList.SetApplianceSpecialist(const Value: boolean);
begin
  FApplianceSpecialist := Value;
end;

procedure TfrmAttendeeList.SetArchitectID(const Value: integer);
begin
  FArchitectID := Value;
end;

procedure TfrmAttendeeList.SetCabinetSpecialist(const Value: boolean);
begin
  FCabinetSpecialist := Value;
end;

procedure TfrmAttendeeList.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmAttendeeList.SetDesignerID(const Value: integer);
begin
  FDesignerID := Value;
end;

procedure TfrmAttendeeList.SetDesignSpecialist(const Value: boolean);
begin
  FDesignSpecialist := Value;
end;

procedure TfrmAttendeeList.SetFloorSpecialist(const Value: boolean);
begin
  FFloorSpecialist := Value;
end;

procedure TfrmAttendeeList.SetJobNumber(const Value: integer);
begin
  FJobNumber := Value;
end;

procedure TfrmAttendeeList.SetShowroomMeetingID(const Value: integer);
begin
  FShowroomMeetingID := Value;
end;

procedure TfrmAttendeeList.SetSolidSurfaceSpecialist(const Value: boolean);
begin
  FSolidSurfaceSpecialist := Value;
end;

procedure TfrmAttendeeList.SetWindowSpecialist(const Value: boolean);
begin
  FWindowSpecialist := Value;
end;

procedure TfrmAttendeeList.tvAttendeeListEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
