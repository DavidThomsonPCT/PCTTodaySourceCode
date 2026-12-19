unit ufrmCopyRoomsTasksFromProject;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit,
  cxButtonEdit, System.UITypes;

type
  TfrmCopyRoomsTasksFromProject = class(TForm)
    tvRooms: TcxGridDBTableView;
    lvRooms: TcxGridLevel;
    grdRooms: TcxGrid;
    qryRooms: TFDQuery;
    dsRooms: TDataSource;
    tvRoomsID: TcxGridDBColumn;
    tvRoomsJobID: TcxGridDBColumn;
    tvRoomsRoomTypeID: TcxGridDBColumn;
    tvRoomsRoomNumber: TcxGridDBColumn;
    tvRoomsRoomName: TcxGridDBColumn;
    tvRoomsLoggedBy: TcxGridDBColumn;
    tvRoomsLoggedDate: TcxGridDBColumn;
    tvRoomsPercentComplete: TcxGridDBColumn;
    tvRoomsCosmeticPart: TcxGridDBColumn;
    tvRoomsNewJobID: TcxGridDBColumn;
    tvRoomsJobNum: TcxGridDBColumn;
    tvRoomsPart: TcxGridDBColumn;
    tvRoomsContractor: TcxGridDBColumn;
    tvRoomsProjectName: TcxGridDBColumn;
    tvRoomsJobName: TcxGridDBColumn;
    tvRoomsJobLocation: TcxGridDBColumn;
    tvRoomsConstructionType: TcxGridDBColumn;
    tvRoomsFinalized_Sales: TcxGridDBColumn;
    tvRoomsEstimateCompleteDate: TcxGridDBColumn;
    tvRoomsEstNoOfCabs: TcxGridDBColumn;
    tvRoomsRoomCount: TcxGridDBColumn;
    tvRoomsTaskCount: TcxGridDBColumn;
    tvRoomsTotalEstTime: TcxGridDBColumn;
    tvRoomsCopy: TcxGridDBColumn;
    updCopyRooms: TFDCommand;
    tvRoomsStructuralOptionsCount: TcxGridDBColumn;
    tvRoomsBaseHouseAmount: TcxGridDBColumn;
    tvRoomsContractAmount: TcxGridDBColumn;
    tvRoomsLFSizeFinalGross: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRoomsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRoomsCopyPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    FJobID: integer;
    FUserID: String;
    FJobNum: string;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property JobNum: string read FJobNum write FJobNum;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCopyRoomsTasksFromProject: TfrmCopyRoomsTasksFromProject;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmCopyRoomsTasksFromProject.FormShow(Sender: TObject);
begin
  qryRooms.Close;
  qryRooms.ParamByName('JobID').AsInteger := FJobID;
  qryRooms.Open();
end;

procedure TfrmCopyRoomsTasksFromProject.tvRoomsCopyPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  sJobID, sJobNum: String;
  iRecordID : integer;
begin
  if tvRooms.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvRooms.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvRooms.DataController.GetValue(iRecordID, tvRoomsJobID.Index));
  sJobNum := VarToStr(tvRooms.DataController.GetValue(iRecordID, tvRoomsJobNum.Index));

  if (MessageDlg('Are you sure you want to Copy Rooms & Tasks?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    updCopyRooms.ParamByName('FromJobID').AsInteger := StrToIntDef(sJobID,-1);
    updCopyRooms.ParamByName('ToJobID').AsInteger := FJobID;
    updCopyRooms.ParamByName('UserID').AsString := FUserID;
    updCopyRooms.Execute();
    MessageDlg('You have copied Rooms & Tasks from '+#13+#10+'Job # '+sJobNum+' to Job # '+FJobNum, mtWarning, [mbOK], 0);
  end;
  Close;
end;

procedure TfrmCopyRoomsTasksFromProject.tvRoomsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCopyRoomsTasksFromProject.tvRoomsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem= tvRoomsCopy then AAllow := True;
end;

end.
