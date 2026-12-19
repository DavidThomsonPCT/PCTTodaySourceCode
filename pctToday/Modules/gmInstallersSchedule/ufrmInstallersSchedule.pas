unit ufrmInstallersSchedule;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, cxGeometry, dxFramedControl, cxContainer,
  dxmdaset, Vcl.Grids, Vcl.DBGrids, cxLabel, dxPanel, cxPC, System.Actions,
  Vcl.ActnList, Vcl.ActnMan, Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls,
  dxPScxEditorLnks, System.RegularExpressions, cxMemo, cxButtons,
  dxPSContainerLnk;

type
  TpctPanel = class(TdxPanel)
  private
    FCrewID: integer;
    FRowID: integer;
    FBadgeNumber: integer;
    FJobID: integer;
  published
    property RowID: integer read FRowID write FRowID;
    property CrewID: integer read FCrewID write FCrewID;
    property BadgeNumber: integer read FBadgeNumber write FBadgeNumber;
    property JobID: integer read FJobID write FJobID;
  end;

type
  TpctLabel = class(TcxLabel)
  private
    FCrewID: integer;
    FRowID: integer;
    FBadgeNumber: integer;
    FJobID: integer;
    FHours: integer;
    FInstallerName: string;
    FComments: string;
  published
    property RowID: integer read FRowID write FRowID;
    property CrewID: integer read FCrewID write FCrewID;
    property BadgeNumber: integer read FBadgeNumber write FBadgeNumber;
    property JobID: integer read FJobID write FJobID;
    property Hours: integer read FHours write FHours;
    property InstallerName: string read FInstallerName write FInstallerName;
    property Comments: string read FComments write FComments;
  end;

type
  TfrmInstallersSchedule = class(TPCTSecureForm)
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    cxPageControl1: TcxPageControl;
    tsSchedule: TcxTabSheet;
    sbSchedule: TScrollBox;
    pnlMain: TdxPanel;
    tsTemplate: TcxTabSheet;
    sbTemplate: TScrollBox;
    pnlTemplateMain: TdxPanel;
    pnlTemplateRow: TdxPanel;
    pnlTemplateDate: TdxPanel;
    lblTemplateDate: TcxLabel;
    pnlTemplateCrewJobEmps: TdxPanel;
    pnlTemplateEmployees: TdxPanel;
    pnlTemplateEmployee: TdxPanel;
    lblTemplateEmployee: TcxLabel;
    pnlTemplateJob: TdxPanel;
    lblTemplateJobCity: TcxLabel;
    lblTemplateJobNum: TcxLabel;
    cxStyleRepository1: TcxStyleRepository;
    styMonday: TcxStyle;
    styTuesday: TcxStyle;
    styWednesday: TcxStyle;
    styThursday: TcxStyle;
    styFriday: TcxStyle;
    stySaturday: TcxStyle;
    stySunday: TcxStyle;
    styCrewName: TcxStyle;
    styJobNum: TcxStyle;
    styCity: TcxStyle;
    styEmployeeName: TcxStyle;
    qryDayRows: TFDQuery;
    qryCrewNames: TFDQuery;
    qryCrewEmployees: TFDQuery;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    dsCrewEmployees: TDataSource;
    dsCrewNames: TDataSource;
    dsDayRows: TDataSource;
    mSchedule: TdxMemData;
    mScheduleRowID: TIntegerField;
    mScheduleCrewID: TIntegerField;
    mScheduleJobID: TIntegerField;
    mScheduleInstallersBadgeNumber: TIntegerField;
    dsSchedule: TDataSource;
    delSchedule: TFDCommand;
    updSchedule: TFDCommand;
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    acDateRange: TAction;
    lblDateRange: TcxLabel;
    lblTemplateDay: TcxLabel;
    qryDayRow_Old: TFDQuery;
    styNoJob: TcxStyle;
    qryJobEmployees: TFDQuery;
    dsobEmployees: TDataSource;
    PopupMenu1: TPopupMenu;
    SplitTime1: TMenuItem;
    Vacation1: TMenuItem;
    Vacation2: TMenuItem;
    updInstallerHours: TFDCommand;
    pnlTemplateCrews: TdxPanel;
    pnlTemplateCrew: TdxPanel;
    lblTemplateCrewName: TcxLabel;
    pnlCrews: TdxPanel;
    mScheduleHours: TIntegerField;
    datPTO: TFDQuery;
    dsPTO: TDataSource;
    stySick: TcxStyle;
    mScheduleComments: TStringField;
    styVacation: TcxStyle;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    InstallersPTO1: TMenuItem;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    acPrintPDF: TAction;
    InstallCrews1: TMenuItem;
    JobsAudit1: TMenuItem;
    acRefresh: TAction;
    AssignEmployeeToCrew1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure sbScheduleMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure acDateRangeExecute(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure SplitTime1Click(Sender: TObject);
    procedure Vacation1Click(Sender: TObject);
    procedure Vacation2Click(Sender: TObject);
    procedure InstallersPTO1Click(Sender: TObject);
    procedure acPrintPDFExecute(Sender: TObject);
    procedure InstallCrews1Click(Sender: TObject);
    procedure JobsAudit1Click(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure AssignEmployeeToCrew1Click(Sender: TObject);
  private
    DateBeginning, DateEnding: TDateTime;
    FHasUpdates: boolean;
    procedure CreateRowPanel(const aRowID: integer);
    function GetCrewName(const aCrewID: integer): String;
    function GetJobNum(const aJobID: integer): String;
    function GetJobCity(const aJobID: integer): String;
    function GetJobInfo(const aJobID: integer): String;
    function GetJobEmployeeName(const aRow, aJobID: integer): String;
    procedure RemoveControls(aControl: TControl);

    procedure LabelDragOverEmployee(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure LabelDragDropEmployee(Sender, Source: TObject; X, Y: Integer);
    procedure PanelDragOverEmployee(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure PanelDragDropEmployee(Sender, Source: TObject; X, Y: Integer);

    procedure LabelDragOverJob(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure PanelDragOverJob(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure PanelDragDropJob(Sender, Source: TObject; X, Y: Integer);

    procedure DraggableLabelMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure LabelOnClick(Sender: TObject);
    procedure PanelOnClick(Sender: TObject);

    procedure BuildSchedule;
    procedure SaveData;

    function ReplaceBetweenParentheses(const aText, aReplacement: string): String;
    procedure LockControlRedraw(Control: TWinControl; Lock: Boolean);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInstallersSchedule: TfrmInstallersSchedule;

implementation

uses uGasBinder, uGridOperations, udmInstallersSchedule, ufrmDateRange,
  ufrmSplitHours, ufrmInstallersPTO, ufrmInstallCrewsDEF, ufrmAssignEmployeeToCrew,
  ufrmJobAuditModule;

{$R *.dfm}

procedure TfrmInstallersSchedule.acCancelExecute(Sender: TObject);
begin
  inherited;
  DateBeginning := Now;
  DateEnding := Now+10;

  lblDateRange.Caption:=
    'Start Date: ' + FormatDateTime('mm/dd/yyyy',DateBeginning) + #10#13 + 'End Date: '+FormatDateTime('mm/dd/yyyy',DateEnding);

  pnlMain.Visible := False;
  RemoveControls(pnlCrews);
  RemoveControls(pnlMain);
  BuildSchedule;
  FHasUpdates := False;
  pnlMain.Visible := True;
end;

procedure TfrmInstallersSchedule.acDateRangeExecute(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange := TfrmDateRange.Create(Self);
  try
    frmDateRange.Top:= ActionToolBar1.Height - 20;
    frmDateRange.Left:= Self.Left + 300;

    if frmDateRange.ShowModal = mrOK then
    begin
      DateBeginning := frmDateRange.dtStartDate;
      DateEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);

      pnlMain.Visible := False;
      RemoveControls(pnlCrews);
      RemoveControls(pnlMain);
      BuildSchedule;
      pnlMain.Visible := True;
    end;
  finally
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmInstallersSchedule.acPrintPDFExecute(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute() then
  begin
    dxComponentPrinter1.ExportToPDF(SaveDialog1.FileName);
  end;
end;

procedure TfrmInstallersSchedule.acRefreshExecute(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  pnlMain.Visible := False;
  RemoveControls(pnlCrews);
  RemoveControls(pnlMain);
  BuildSchedule;
  pnlMain.Visible := True;
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallersSchedule.acSaveExecute(Sender: TObject);
begin
  inherited;
  SaveData;
  pnlMain.Visible := False;
  RemoveControls(pnlCrews);
  RemoveControls(pnlMain);
  BuildSchedule;
  FHasUpdates := False;
  pnlMain.Visible := True;
end;

procedure TfrmInstallersSchedule.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := FHasUpdates;
  acCancel.Enabled := acSave.Enabled;
  acDateRange.Enabled := not(acSave.Enabled);
end;

procedure TfrmInstallersSchedule.AssignEmployeeToCrew1Click(Sender: TObject);
var
  frmAssignEmployeeToCrew: TfrmAssignEmployeeToCrew;
begin
  inherited;
  frmAssignEmployeeToCrew := TfrmAssignEmployeeToCrew.Create(Self);
  try
    frmAssignEmployeeToCrew.ShowModal;
  finally
    frmAssignEmployeeToCrew.Release;
  end;
  Screen.Cursor := crHourGlass;
  pnlMain.Visible := False;
  RemoveControls(pnlCrews);
  RemoveControls(pnlMain);
  BuildSchedule;
  pnlMain.Visible := True;
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallersSchedule.BuildSchedule;
var
  aCrew, aCrewJobEmployee : TpctPanel;
  lblCrew: TcxLabel;
begin
  LockWindowUpdate(Self.Handle);

  qryJobInfo.Close;
  qryJobInfo.ParamByName('StartDate').AsDateTime := DateBeginning;
  qryJobInfo.ParamByName('EndDate').AsDateTime := DateEnding;
  qryJobInfo.Open();

  qryJobEmployees.Close;
  qryJobEmployees.ParamByName('StartDate').AsDateTime := DateBeginning;
  qryJobEmployees.ParamByName('EndDate').AsDateTime := DateEnding;
  qryJobEmployees.Open();

  qryDayRows.Close;
  qryDayRows.ParamByName('StartDate').AsDateTime := DateBeginning;
  qryDayRows.ParamByName('EndDate').AsDateTime := DateEnding;
  qryDayRows.Open();
  qryDayRows.First;
  if not(qryDayRows.FieldByName('RowID').IsNull) then
  begin
    while not qryDayRows.eof do
    begin
      CreateRowPanel(qryDayRows.FieldByName('RowID').AsInteger);
      qryDayRows.Next;
    end;
    qryDayRows.First;
  end;

  {$region 'Crew Name Panel'}
  for var i := 3 to qryDayRows.FieldCount - 1 do
  begin
    var sCrewID := qryDayRows.Fields[i].FieldName;
    aCrew := TpctPanel.Create(Self);
    aCrew.Parent := pnlCrews; //aCrewJobEmployee;
    aCrew.Name := 'pnlCrew_'+sCrewID;
    aCrew.CrewID := StrToIntDEF(sCrewID,0);
    aCrew.Align := pnlTemplateCrew.Align;
    aCrew.Width := pnlTemplateCrewJobEmps.Width;
    aCrewJobEmployee := TpctPanel(FindComponent('pnlCrewJobEmployee_'+qryDayRows.FieldByName('RowID').AsString+'_'+sCrewID));
    if aCrewJobEmployee <> nil then
    begin
      aCrew.Align := alNone;
      aCrew.Left := aCrewJobEmployee.Left+3;
    end;
    aCrew.Frame := pnlTemplateCrew.Frame;
    aCrew.OnClick := PanelOnClick;
      lblCrew := TcxLabel.Create(Self);
      lblCrew.Parent := aCrew;
      lblCrew.Name := 'lblCrew_'+sCrewID;
      lblCrew.Align := lblTemplateCrewName.Align;
      lblCrew.Properties.Alignment.Horz := lblTemplateCrewName.Properties.Alignment.Horz;
      lblCrew.Properties.Alignment.Vert := lblTemplateCrewName.Properties.Alignment.Vert;
      lblCrew.Properties.WordWrap := lblTemplateCrewName.Properties.WordWrap;
      lblCrew.Caption := GetCrewName(StrToIntDef(sCrewID,0));   // Get Crew Name
      lblCrew.Style.Color := styCrewName.Color;
      lblCrew.Style.Font := lblTemplateCrewName.Style.Font;
      lblCrew.OnClick := LabelOnClick;
  end;
  {$endregion}

  pnlMain.Height := qryDayRows.RecordCount * pnlTemplateRow.Height;
  pnlMain.Width := pnlTemplateDate.Width +(pnlTemplateCrewJobEmps.Width * (qryDayRows.FieldCount - 3));
//  pnlMain.Width :=  (pnlTemplateCrew.Width * (qryDayRows.FieldCount - 4))+pnlTemplateDate.Width;

  LockWindowUpdate(0); // Unlock painting
  Invalidate;
end;

procedure TfrmInstallersSchedule.CreateRowPanel(const aRowID: integer);
var
  aRow, aDate, aCrewJobEmployee: TpctPanel;
  aCrew, aJob, aEmployees, aEmployee: TpctPanel;
  lblDate, lblDay, lblCrew, lblCity: TcxLabel;
  lblEmployee, lblJobInfo: TpctLabel;
begin

  {$region 'Row Panel'}
  aRow := TpctPanel.Create(Self);
  aRow.Parent := pnlMain;
  aRow.Name := 'pnlRow_'+ IntToStr(aRowID);
  aRow.Tag := aRowID;
  aRow.Align := pnlTemplateRow.Align;
  aRow.Height := pnlTemplateRow.Height;
  aRow.Frame := pnlTemplateRow.Frame;
  aRow.OnClick := PanelOnClick;
  {$endregion}

  {$region 'Create Date Panel'}
  aDate := TpctPanel.Create(Self);
  aDate.Parent := aRow;
  aDate.Name := 'pnlDate_'+ IntToStr(aRowID);
  aDate.Tag := aRowID;
//  aDate.Align := pnlTemplateDate.Align;
  aDate.Frame := pnlTemplateDate.Frame;
  aDate.Width := pnlTemplateDate.Width;
  aDate.OnClick := PanelOnClick;

    lblDate := TcxLabel.Create(Self);
    lblDate.Parent := aDate;
    lblDate.Name := 'lblDate_'+IntToStr(aRowID);
    lblDate.Align := lblTemplateDate.Align;
    lblDate.AutoSize := False;
    lblDate.Properties.Angle := lblTemplateDate.Properties.Angle;
    lblDate.Properties.Alignment.Horz := lblTemplateDate.Properties.Alignment.Horz;
    lblDate.Properties.Alignment.Vert := lblTemplateDate.Properties.Alignment.Vert;
    lblDate.Properties.WordWrap := lblTemplateDate.Properties.WordWrap;
    lblDate.Height := lblTemplateDate.Height;
    lblDate.Caption := qryDayRows.FieldByName('PlannedInstallDate').AsString;
    lblDate.Style.Font := lblTemplateDate.Style.Font;
    lblDate.ParentColor := lblTemplateDate.ParentColor;
    lblDate.ParentFont := lblTemplateDate.ParentFont;

    lblDay := TcxLabel.Create(Self);
    lblDay.Parent := aDate;
    lblDay.Name := 'lblDayName_'+IntToStr(aRowID);
    lblDay.Align := lblTemplateDay.Align;
    lblDay.Height := lblTemplateDay.Height;
    lblDay.Properties.Angle := lblTemplateDay.Properties.Angle;
    lblDay.Properties.Alignment.Horz := lblTemplateDay.Properties.Alignment.Horz;
    lblDay.Properties.Alignment.Vert := lblTemplateDay.Properties.Alignment.Vert;
    lblDay.Properties.WordWrap := lblTemplateDay.Properties.WordWrap;
    lblDay.Caption := qryDayRows.FieldByName('WeekDays').AsString;
    if ContainsText(lblDay.Caption,'Mon') then lblDay.Style.Color := styMonday.Color;
    if ContainsText(lblDay.Caption,'Tues') then lblDay.Style.Color := styTuesday.Color;
    if ContainsText(lblDay.Caption,'Wed') then lblDay.Style.Color := styWednesday.Color;
    if ContainsText(lblDay.Caption,'Thurs') then lblDay.Style.Color := styThursday.Color;
    if ContainsText(lblDay.Caption,'Fri') then lblDay.Style.Color := styFriday.Color;
    if ContainsText(lblDay.Caption,'Sat') then lblDay.Style.Color := stySaturday.Color;
    if ContainsText(lblDay.Caption,'Sun') then lblDay.Style.Color := stySunday.Color;
    lblDay.Style.Font := lblTemplateDay.Style.Font;

  {$endregion}

  {$region 'Crew/Job/Employee Panel'}

  for var i := 3 to qryDayRows.FieldCount - 1 do
  begin
    var sCrewID := qryDayRows.Fields[i].FieldName;
    var sJobID := qryDayRows.FieldByName(sCrewID).AsString;

    aCrewJobEmployee := TpctPanel.Create(Self);
    aCrewJobEmployee.Parent := aRow;
    aCrewJobEmployee.Name := 'pnlCrewJobEmployee_'+ IntToStr(aRowID)+'_'+sCrewID;
    aCrewJobEmployee.RowID := aRowID;
    aCrewJobEmployee.CrewID := StrToIntDEF(sCrewID,0);
    aCrewJobEmployee.Tag := aRowID;
    aCrewJobEmployee.Align := alLeft; //pnlTemplateCrewJobEmps.Align;
    aCrewJobEmployee.Frame := pnlTemplateCrewJobEmps.Frame;
    aCrewJobEmployee.Width := pnlTemplateCrewJobEmps.Width;
    aCrewJobEmployee.OnClick := PanelOnClick;

      {$region 'Crew Name Panel - Moved'}
//      aCrew := TpctPanel.Create(Self);
//      aCrew.Parent := aCrewJobEmployee;
//      aCrew.Name := 'pnlCrew_'+ IntToStr(aRowID)+'_'+sCrewID;
//      aCrew.RowID := aRowID;
//      aCrew.CrewID := StrToIntDEF(sCrewID,0);
//      aCrew.Tag := aRowID;
//      aCrew.Align := pnlTemplateCrew.Align;
//      aCrew.Frame := pnlTemplateCrew.Frame;
//      aCrew.Height := pnlTemplateCrew.Height;
//        lblCrew := TcxLabel.Create(Self);
//        lblCrew.Parent := aCrew;
//        lblCrew.Name := 'lblCrew_'+IntToStr(aRowID)+'_'+sCrewID;
//        lblCrew.Align := lblTemplateCrewName.Align;
//        lblCrew.Properties.Alignment.Horz := lblTemplateCrewName.Properties.Alignment.Horz;
//        lblCrew.Properties.Alignment.Vert := lblTemplateCrewName.Properties.Alignment.Vert;
//        lblCrew.Properties.WordWrap := lblTemplateCrewName.Properties.WordWrap;
//        lblCrew.Caption := GetCrewName(StrToIntDef(sCrewID,0));   // Get Crew Name
//        lblCrew.Style.Color := styCrewName.Color;
//        lblCrew.Style.Font := lblTemplateCrewName.Style.Font;
      {$endregion}

      {$region 'Job Panel'}
      if sCrewID <> '11' then
      begin
        aJob := TpctPanel.Create(Self);
        aJob.Parent := aCrewJobEmployee;
        aJob.Name := 'pnlJob_'+ IntToStr(aRowID)+'_'+sCrewID+'_'+sJobID;
        aJob.RowID := aRowID;
        aJob.CrewID := StrToIntDEF(sCrewID,0);
        aJob.JobID := StrToIntDEF(sJobID,0);
        aJob.Tag := aRowID;
        aJob.Frame := pnlTemplateJob.Frame;
        aJob.Align := pnlTemplateJob.Align;
        aJob.Height := pnlTemplateJob.Height;
        aJob.OnDragOver := PanelDragOverJob;
        aJob.OnDragDrop := PanelDragDropJob;
        aJob.Color := styJobNum.Color;
        aJob.Font := styJobNum.Font;
        aJob.OnClick := PanelOnClick;

        {$region 'Job# Label'}
        if Length(sJobID) > 0 then
        begin
          lblJobInfo := TpctLabel.Create(Self);
          lblJobInfo.Parent := aJob;
          lblJobInfo.Name := 'lblJob_'+IntToStr(aRowID)+'_'+sCrewID+'_'+sJobID;
          lblJobInfo.Tag := StrToIntDEF(sJobID,0);
          lblJobInfo.Align := lblTemplateJobNum.Align;
          lblJobInfo.Height := lblTemplateJobNum.Height;
          lblJobInfo.Properties.Angle := lblTemplateJobNum.Properties.Angle;
          lblJobInfo.Properties.Alignment.Horz := lblTemplateJobNum.Properties.Alignment.Horz;
          lblJobInfo.Properties.Alignment.Vert := lblTemplateJobNum.Properties.Alignment.Vert;
          lblJobInfo.Properties.WordWrap := lblTemplateJobNum.Properties.WordWrap;
          lblJobInfo.Caption := GetJobNum(StrToIntDef(sJobID,0)); //Get Job Info
          lblJobInfo.JobID := StrToIntDef(sJobID,0);
          lblJobInfo.OnClick := LabelOnClick;
          if Length(lblJobInfo.Caption) = 0 then
          begin
            lblJobInfo.Style.Color := styNoJob.Color;
            lblJobInfo.Style.Font := styNoJob.Font;
          end
          else
          begin
            lblJobInfo.Style.Color := styJobNum.Color;
            lblJobInfo.Style.Font := styJobNum.Font;
            lblJobInfo.OnDragOver := LabelDragOverJob;
            lblJobInfo.OnMouseDown := DraggableLabelMouseDown;
          end;
        {$endregion}

        {$region 'City Label'}
          lblCity := TcxLabel.Create(Self);
          lblCity.Parent := aJob;
          lblCity.Name := 'lblJobCity'+IntToStr(aRowID)+'_'+sCrewID;
          lblCity.Align := lblTemplateJobCity.Align;
          lblCity.Height := lblTemplateJobCity.Height;
          lblCity.Properties.Angle := lblTemplateJobCity.Properties.Angle;
          lblCity.Properties.Alignment.Horz := lblTemplateJobCity.Properties.Alignment.Horz;
          lblCity.Properties.Alignment.Vert := lblTemplateJobCity.Properties.Alignment.Vert;
          lblCity.Properties.WordWrap := lblTemplateJobCity.Properties.WordWrap;
          lblCity.Caption := GetJobCity(StrToIntDef(sJobID,0));
          lblCity.Style.Color := styCity.Color;
          lblCity.Style.Font := styCity.Font;
          lblCity.OnClick := LabelOnClick;
       if Length(lblCity.Caption) = 0 then
          begin
            lblCity.Style.Color := styNoJob.Color;
            lblCity.Style.Font := styNoJob.Font;
          end
          else
          begin
            lblCity.Style.Color := styJobNum.Color;
            lblCity.Style.Font := styJobNum.Font;
            lblCity.OnDragOver := LabelDragOverJob;
            lblCity.OnMouseDown := DraggableLabelMouseDown;
          end;
        {$endregion}
        end;
      end;
      {$endregion}

      {$region 'Employees Panel'}
      aEmployees := TpctPanel.Create(Self);
      aEmployees.Parent := aCrewJobEmployee;
      aEmployees.Name := 'pnlEmployees_'+ IntToStr(aRowID)+'_'+sCrewID+'_'+sJobID;
      aEmployees.RowID := aRowID;
      aEmployees.CrewID := StrToIntDEF(sCrewID,0);
      aEmployees.JobID := StrToIntDEF(sJobID,0);
      aEmployees.Tag := aRowID;
      aEmployees.Align := pnlTemplateEmployees.Align;

      //      if sCrewID = '11' then
//        aEmployees.Align := alClient  //pnlTemplateEmployees.Align;
//      else
//        aEmployees.Align := alRight;  //pnlTemplateEmployees.Align;

      aEmployees.Frame := pnlTemplateEmployees.Frame;
//      aEmployees.Width := pnlTemplateEmployees.Width;
      aEmployees.OnDragOver := PanelDragOverEmployee;
      aEmployees.OnDragDrop := PanelDragDropEmployee;
      aEmployees.OnClick := PanelOnClick;

          {$region 'Employee Panel'}
          var jeJobID := IfThen(Length(sJobID) > 0, sJobID, '0');
          qryJobEmployees.Filter := 'RowID = '+IntToStr(aRowID) + ' AND CrewID = '+sCrewID+' AND  JobID = '+jeJobID;
          qryJobEmployees.First;
          while not qryJobEmployees.eof do
          begin
            aEmployee := TpctPanel.Create(Self);
            aEmployee.Parent := aEmployees;

            aEmployee.Name := 'pnlEmployee_'
              +qryJobEmployees.FieldByName('RowID').AsString+'_'
               +qryJobEmployees.FieldByName('CrewID').AsString+'_'
                +qryJobEmployees.FieldByName('InstallersBadgeNumber').AsString+'_'
                 +qryJobEmployees.FieldByName('JobID').AsString;

            aEmployee.RowID := qryJobEmployees.FieldByName('RowID').AsInteger;
            aEmployee.CrewID := qryJobEmployees.FieldByName('CrewID').AsInteger;
            aEmployee.JobID := qryJobEmployees.FieldByName('JobID').AsInteger;
            aEmployee.BadgeNumber := qryJobEmployees.FieldByName('InstallersBadgeNumber').AsInteger;
            aEmployee.Tag := 1;
            aEmployee.Align := pnlTemplateEmployee.Align;
            aEmployee.Frame := pnlTemplateEmployee.Frame;
            aEmployee.Height := pnlTemplateEmployee.Height;
            aEmployee.OnClick := PanelOnClick;

              {$region 'Employee Label'}
              lblEmployee := TpctLabel.Create(Self);
              lblEmployee.Parent := aEmployee;
              lblEmployee.Name := 'lblEmployee_'+
                qryJobEmployees.FieldByName('RowID').AsString+'_'+
                 qryJobEmployees.FieldByName('CrewID').AsString+'_'+
                  qryJobEmployees.FieldByName('InstallersBadgeNumber').AsString+'_'+
                    qryJobEmployees.FieldByName('JobID').AsString;
              lblEmployee.Align := lblTemplateEmployee.Align;
              lblEmployee.Top := lblTemplateEmployee.Top;
              lblEmployee.Left := lblTemplateEmployee.Left;
              lblEmployee.Height := lblTemplateEmployee.Height;
              lblEmployee.Properties.Alignment.Horz := lblTemplateEmployee.Properties.Alignment.Horz;
              lblEmployee.Properties.Alignment.Vert := lblTemplateEmployee.Properties.Alignment.Vert;
              lblEmployee.Properties.WordWrap := lblTemplateEmployee.Properties.WordWrap;
              lblEmployee.RowID := qryJobEmployees.FieldByName('RowID').AsInteger;
              lblEmployee.CrewID := qryJobEmployees.FieldByName('CrewID').AsInteger;
              lblEmployee.JobID := qryJobEmployees.FieldByName('JobID').AsInteger;
              lblEmployee.BadgeNumber := qryJobEmployees.FieldByName('InstallersBadgeNumber').AsInteger;
              lblEmployee.Hours := qryJobEmployees.FieldByName('Hours').AsInteger;
              lblEmployee.InstallerName := qryJobEmployees.FieldByName('FullName').AsString;
              lblEmployee.Caption := lblEmployee.InstallerName+' ('+IntToStr(lblEmployee.Hours)+')';
              lblEmployee.Style.Color := styEmployeeName.Color;
              lblEmployee.Style.Font := styEmployeeName.Font;
              lblEmployee.OnClick := LabelOnClick;
              lblEmployee.OnMouseDown := DraggableLabelMouseDown;
              lblEmployee.OnDragOver := LabelDragOverEmployee;
              lblEmployee.OnDragDrop := LabelDragDropEmployee;
              lblEmployee.PopupMenu := PopupMenu1;

            qryJobEmployees.Next;
              {$endregion}
          end;
          {$endregion}

      {$endregion}
  end;
  {$endregion}

  aDate.Align := alLeft;
  aCrewJobEmployee.Align := alLeft;
end;

procedure TfrmInstallersSchedule.DraggableLabelMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then (Sender as TcxLabel).BeginDrag(False); // Start dragging
end;

procedure TfrmInstallersSchedule.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;

  cxPageControl1.ActivePageIndex := 0;
  cxPageControl1.HideTabs := True;
end;

procedure TfrmInstallersSchedule.FormShow(Sender: TObject);
begin
  inherited;
  DateBeginning := Now;
  DateEnding := Now+10;

  lblDateRange.Caption:=
    'Start Date: ' + FormatDateTime('mm/dd/yyyy',DateBeginning) + #10#13 + 'End Date: '+FormatDateTime('mm/dd/yyyy',DateEnding);

  qryCrewNames.Close;
  qryCrewNames.Open();

  BuildSchedule;

  FHasUpdates := False;
end;


function TfrmInstallersSchedule.GetCrewName(const aCrewID: integer): String;
begin
  Result := 'Crew Name not Found';
  if qryCrewNames.Locate('ID',aCrewID,[]) then Result := qryCrewNames.FieldByName('Description').AsString;
end;

function TfrmInstallersSchedule.GetJobCity(const aJobID: integer): String;
begin
  Result := '';
  if aJobID = 0 then exit;

  if qryJobInfo.Locate('JobID',aJobID,[]) then
    Result := qryJobInfo.FieldByName('JobCity').AsString
  else
    Result := 'Job not Found';
end;

function TfrmInstallersSchedule.GetJobEmployeeName(const aRow,
  aJobID: integer): String;
begin
  Result := 'Empl. not Found';
  if not(qryJobEmployees.Locate('RowID;JobID', VarArrayOf([aRow,aJobID]),[])) then
    Result := qryJobEmployees.FieldByName('FullName').AsString;
end;

function TfrmInstallersSchedule.GetJobInfo(const aJobID: integer): String;
begin
  Result := '';
  if aJobID = 0 then exit;

  if qryJobInfo.Locate('JobID',aJobID,[]) then
    Result := 'Job#: '+qryJobInfo.FieldByName('JobNumCity').AsString
  else
    Result := 'Job not Found';
end;

function TfrmInstallersSchedule.GetJobNum(const aJobID: integer): String;
begin
  Result := '';
  if aJobID = 0 then exit;

  if qryJobInfo.Locate('JobID',aJobID,[]) then
    Result := 'Job#: '+qryJobInfo.FieldByName('JobNum').AsString+' '+qryJobInfo.FieldByName('TotalEstTime').AsString
  else
    Result := 'Job not Found';
end;

procedure TfrmInstallersSchedule.InstallCrews1Click(Sender: TObject);
var
  frmInstallCrewsDEF: TfrmInstallCrewsDEF;
begin
  inherited;
  frmInstallCrewsDEF := TfrmInstallCrewsDEF.Create(Self);
  try
    frmInstallCrewsDEF.ShowModal;
  finally
    frmInstallCrewsDEF.Release;
  end;
  Screen.Cursor := crHourGlass;
  pnlMain.Visible := False;
  RemoveControls(pnlCrews);
  RemoveControls(pnlMain);
  BuildSchedule;
  pnlMain.Visible := True;
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallersSchedule.InstallersPTO1Click(Sender: TObject);
var
  frmInstallersPTO: TfrmInstallersPTO;
begin
  inherited;
  frmInstallersPTO := TfrmInstallersPTO.Create(Self);
  try
    frmInstallersPTO.ShowModal;
  finally
    frmInstallersPTO.Release;
  end;
end;

procedure TfrmInstallersSchedule.JobsAudit1Click(Sender: TObject);
var
  frmJobAuditModule: TfrmJobAuditModule;
begin
  inherited;
  frmJobAuditModule := TfrmJobAuditModule.Create(Self);
  try
    frmJobAuditModule.ShowModal;
  finally
    frmJobAuditModule.release;
  end;
end;

procedure TfrmInstallersSchedule.LabelDragDropEmployee(Sender, Source: TObject; X,
  Y: Integer);
var
  Drag, Drop :TpctPanel;
begin
  if (Source is TcxDragControlObject) and (Sender is TcxLabel) then
  begin
    Drop :=  TpctPanel(TpctLabel(Sender).Parent.Parent);
    TpctLabel(Sender).Comments := 'Work';
    Drag :=  TpctPanel(TcxDragControlObject(Source).Control.Parent);
    Drag.Parent := Drop;
    Drag.Align := alBottom;
    Drag.RowID := Drop.RowID;
    Drag.CrewID := Drop.CrewID;
    Drag.JobID := Drop.JobID;
    FHasUpdates := True;
  end;
end;

procedure TfrmInstallersSchedule.LabelDragOverEmployee(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept :=
    ((Source is TcxDragControlObject) and
      ContainsText(TcxDragControlObject(Source).Control.Name, 'Employee') and
       (TpctLabel(Sender).JobID <> 0)) and (TpctLabel(Sender).RowID = TpctLabel(TcxDragControlObject(Source).Control).RowID);
end;

procedure TfrmInstallersSchedule.LabelDragOverJob(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept :=
    (Source is TcxDragControlObject) and
     ContainsText(TcxDragControlObject(Source).Control.Name, 'Job') and
      (TpctLabel(Sender).JobID = 0);
end;

procedure TfrmInstallersSchedule.LabelOnClick(Sender: TObject);
begin
  pctSecureStatusBar.Panels.Items[1].Text := 'Label: '+ TcxLabel(Sender).Name;
end;

procedure TfrmInstallersSchedule.LockControlRedraw(Control: TWinControl;
  Lock: Boolean);
begin
  if Control.HandleAllocated then
    SendMessage(Control.Handle, WM_SETREDRAW, Ord(not Lock), 0);
end;

procedure TfrmInstallersSchedule.PanelDragDropEmployee(Sender, Source: TObject; X,
  Y: Integer);
var
  Drag, Drop, aCopyEmployee :TpctPanel;
  iRowID, iJobID, iBadgeNumber, iHours: integer;
  aLabel: TpctLabel;
begin
  if (Source is TcxDragControlObject) and (Sender is TpctPanel) then
  begin
    Drop := TpctPanel(Sender);
    Drag := TpctPanel(TcxDragControlObject(Source).Control.Parent);
    Drag.Parent := Drop;
    Drag.Align := alBottom;
    Drag.RowID := Drop.RowID;
    Drag.CrewID := Drop.CrewID;
    Drag.JobID := Drop.JobID;

    FHasUpdates := True;

    if Drop.CrewID = 11 then exit;
    TpctLabel(Drag.Controls[0]).Comments := 'Work';
  end;
end;

procedure TfrmInstallersSchedule.PanelDragDropJob(Sender, Source: TObject; X,
  Y: Integer);
var
  Drag, Drop, aEmployee :TpctPanel;
  lblJobInfo: TpctLabel;
  lblEmployee: TpctLabel;
begin
  if (Source is TcxDragControlObject) and (Sender is TpctPanel) then
  begin
    Drop := TpctPanel(Sender);
    Drag := TpctPanel(TcxDragControlObject(Source).Control.Parent);
    Drop.CrewID := Drag.CrewID;
    Drop.BadgeNumber := Drag.BadgeNumber;
    Drop.JobID := Drag.JobID;

    lblJobInfo := TpctLabel.Create(Self);
    lblJobInfo.Parent := Drop;
    lblJobInfo.Name := 'lblJob_'+IntToStr(Drop.RowID)+'_'+IntToStr(Drag.CrewID)+'_'+IntToStr(Drag.JobID);
    lblJobInfo.Tag := Drag.JobID;
    lblJobInfo.JobID := Drag.JobID;
    lblJobInfo.Align := lblTemplateJobNum.Align;
    lblJobInfo.Height := lblTemplateJobNum.Height;
    lblJobInfo.Properties.Angle := lblTemplateJobNum.Properties.Angle;
    lblJobInfo.Properties.Alignment.Horz := lblTemplateJobNum.Properties.Alignment.Horz;
    lblJobInfo.Properties.Alignment.Vert := lblTemplateJobNum.Properties.Alignment.Vert;
    lblJobInfo.Properties.WordWrap := lblTemplateJobNum.Properties.WordWrap;
    lblJobInfo.Caption := GetJobNum(Drag.JobID); //Get Job Info
    lblJobInfo.OnClick := LabelOnClick;
    lblJobInfo.Style.Color := styJobNum.Color;
    lblJobInfo.Style.Font := styJobNum.Font;
    lblJobInfo.OnDragOver := LabelDragOverJob;
    lblJobInfo.OnMouseDown := DraggableLabelMouseDown;

    // Add Crew installers
    {$region 'Employee Panel'}
    qryCrewEmployees.Close;
    qryCrewEmployees.Open();
    qryCrewEmployees.First;
    qryCrewEmployees.Filter := 'CrewID = '+IntToStr(Drag.CrewID);
    qryCrewEmployees.Filtered := True;
    while not qryCrewEmployees.eof do
    begin
      aEmployee := TpctPanel.Create(Self);
      aEmployee.Parent := TpctPanel(FindComponent('pnlEmployees_'+IntToStr(Drop.RowID)+'_'+IntToStr(Drop.CrewID)+'_'));
      aEmployee.Name :=
        'pnlEmployee_'+IntToStr(Drop.RowID)+'_'+
          IntToStr(Drop.CrewID)+'_'+
           qryCrewEmployees.FieldByName('InstallersBadgeNumber').AsString+'_'+
            IntToStr(Drop.JobID);
      aEmployee.RowID := Drop.RowID;
      aEmployee.CrewID := Drop.CrewID;
      aEmployee.JobID := Drop.JobID;
      aEmployee.BadgeNumber := qryCrewEmployees.FieldByName('InstallersBadgeNumber').AsInteger;
      aEmployee.Tag := 1;
      aEmployee.Align := pnlTemplateEmployee.Align;
      aEmployee.Frame := pnlTemplateEmployee.Frame;
      aEmployee.Height := pnlTemplateEmployee.Height;
      aEmployee.OnClick := PanelOnClick;

        {$region 'Employee Label'}
        lblEmployee := TpctLabel.Create(Self);
        lblEmployee.Parent := aEmployee;
        lblEmployee.Name :=
          'lblEmployee_'+ IntToStr(Drop.RowID)+'_'+
            IntToStr(Drop.CrewID)+'_'+
             qryCrewEmployees.FieldByName('InstallersBadgeNumber').AsString+'_'+
              IntToStr(Drop.JobID);
        lblEmployee.Align := lblTemplateEmployee.Align;
        lblEmployee.Top := lblTemplateEmployee.Top;
        lblEmployee.Left := lblTemplateEmployee.Left;
        lblEmployee.Height := lblTemplateEmployee.Height;
        lblEmployee.Properties.Alignment.Horz := lblTemplateEmployee.Properties.Alignment.Horz;
        lblEmployee.Properties.Alignment.Vert := lblTemplateEmployee.Properties.Alignment.Vert;
        lblEmployee.Properties.WordWrap := lblTemplateEmployee.Properties.WordWrap;
        lblEmployee.RowID := Drop.RowID;
        lblEmployee.CrewID := Drop.CrewID;
        lblEmployee.JobID :=  Drop.JobID;
        lblEmployee.BadgeNumber := qryCrewEmployees.FieldByName('InstallersBadgeNumber').AsInteger;
        lblEmployee.Hours := qryCrewEmployees.FieldByName('Hours').AsInteger;
        lblEmployee.InstallerName := qryCrewEmployees.FieldByName('FullName').AsString;
        lblEmployee.Caption := lblEmployee.InstallerName+' ('+IntToStr(lblEmployee.Hours)+')';
        lblEmployee.Style.Color := styEmployeeName.Color;
        lblEmployee.Style.Font := styEmployeeName.Font;
        lblEmployee.OnClick := LabelOnClick;
        lblEmployee.OnMouseDown := DraggableLabelMouseDown;
        lblEmployee.OnDragOver := LabelDragOverEmployee;
        lblEmployee.OnDragDrop := LabelDragDropEmployee;
        lblEmployee.PopupMenu := PopupMenu1;

        qryCrewEmployees.Next;
        {$endregion}
    end;
    qryCrewEmployees.Close;
    {$endregion}

    FHasUpdates := True;
  end;
end;

procedure TfrmInstallersSchedule.PanelDragOverEmployee(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept :=
    ((Source is TcxDragControlObject) and
     (ContainsText(TcxDragControlObject(Source).Control.Name, 'Employee') and
      (TpctPanel(Sender).JobID <> 0)) or (TpctPanel(Sender).CrewID = 11)) and
       ((TpctPanel(Sender).RowID) = (TpctLabel(TcxDragControlObject(Source).Control).RowID));
end;

procedure TfrmInstallersSchedule.PanelDragOverJob(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept :=
    (Source is TcxDragControlObject) and
      ContainsText(TcxDragControlObject(Source).Control.Name, 'Job') and
       (TpctPanel(Sender).JobID = 0);
 end;

procedure TfrmInstallersSchedule.PanelOnClick(Sender: TObject);
begin
  pctSecureStatusBar.Panels.Items[1].Text := 'Panel: '+ TpctPanel(Sender).Name;
end;

procedure TfrmInstallersSchedule.RemoveControls(aControl: TControl);
var
  i : integer;
  Item : TControl;
begin
  if AControl is TWinControl then

  for i := (TWinControl(aControl).ControlCount - 1) downto 0 do
  begin
    Item := TWinControl(aControl).controls[i];
    Item.Free;
  end;
end;

function TfrmInstallersSchedule.ReplaceBetweenParentheses(const aText,
  aReplacement: string): String;
begin
  Result := TRegEx.Replace(aText,'\([^)]*\)','(' + aReplacement + ')',[roMultiLine]);
end;

procedure TfrmInstallersSchedule.SaveData;
var
  pnl: TpctPanel;
begin
  delSchedule.ParamByName('StartDate').AsDateTime := DateBeginning;
  delSchedule.ParamByName('EndDate').AsDateTime := DateEnding;
  delSchedule.Execute();

  mSchedule.Close;
  mSchedule.Open;

  qryDayRows.First;
  while not qryDayRows.eof do
  begin
    for var i := 0 to Componentcount - 1 do
    begin
      if (components[i] is TpctPanel) then
      begin
        pnl := TpctPanel(components[i]);
        if (ContainsText(pnl.Name,'pnlEmployee')) and not(ContainsText(pnl.Name,'pnlEmployees')) then
        begin
          if (pnl.JobID <> 0) or (pnl.CrewID = 11) then
          begin
            if not(mSchedule.Locate('RowID;CrewID;JobID;InstallersBadgeNumber',
              VarArrayOf([pnl.RowID,pnl.CrewID,pnl.JobID,pnl.BadgeNumber]),[])) then
            begin
              mschedule.Insert;
              mSchedule.FieldByName('RowID').AsInteger := pnl.RowID;
              mSchedule.FieldByName('CrewID').AsInteger := pnl.CrewID;
              mSchedule.FieldByName('InstallersBadgeNumber').AsInteger := pnl.BadgeNumber;
              mSchedule.FieldByName('JobID').AsInteger := pnl.JobID;
              mSchedule.FieldByName('Hours').AsInteger := TpctLabel(pnl.Controls[0]).Hours;
              mSchedule.FieldByName('Comments').AsString := TpctLabel(pnl.Controls[0]).Comments;
              mschedule.Post;

              updSchedule.ParamByName('RowID').AsInteger := pnl.RowID;
              updSchedule.ParamByName('CrewID').AsInteger := pnl.CrewID;
              updSchedule.ParamByName('InstallersBadgeNumber').AsInteger := pnl.BadgeNumber;
              updSchedule.ParamByName('JobID').AsInteger := pnl.JobID;
              updSchedule.ParamByName('Hours').AsInteger := TpctLabel(pnl.Controls[0]).Hours;
              updSchedule.ParamByName('Comments').AsString := TpctLabel(pnl.Controls[0]).Comments;
              updSchedule.Execute();
            end;
          end;
        end;
      end;
    end;

    qryDayRows.Next;
  end;
end;

procedure TfrmInstallersSchedule.sbScheduleMouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
var
  I: Integer;
begin
  inherited;
  Handled := PtInRect(TScrollBox(Sender).ClientRect, TScrollBox(Sender).ScreenToClient(MousePos));
  if Handled then
    for I := 1 to Mouse.WheelScrollLines do
    try
      if WheelDelta > 0 then
        TScrollBox(Sender).Perform(WM_VSCROLL, SB_LINEUP, 0)
      else
        TScrollBox(Sender).Perform(WM_VSCROLL, SB_LINEDOWN, 0);
    finally
      TScrollBox(Sender).Perform(WM_VSCROLL, SB_ENDSCROLL, 0);
    end;
end;

procedure TfrmInstallersSchedule.SplitTime1Click(Sender: TObject);
var
  iRowID, iJobID, iBadgeNumber, iHours1, iHours2: integer;
  ScreenPt: TPoint;
  aEmployee, aCopyEmployee: TpctPanel;
  aLabel, lblEmployee: TpctLabel;
begin
  inherited;
  iRowID := TpctPanel(TcxLabel(PopupMenu1.PopupComponent).Parent).RowID;
  iJobID := TpctPanel(TcxLabel(PopupMenu1.PopupComponent).Parent).JobID;
  iBadgeNumber := TpctPanel(TcxLabel(PopupMenu1.PopupComponent).Parent).BadgeNumber;

  aEmployee := TpctPanel(TcxLabel(PopupMenu1.PopupComponent).Parent);
  ScreenPt := aEmployee.ClientToParent(TPoint.Create(0,0), Self);
  frmSplitHours.Top := ScreenPt.Y - 5;
  frmSplitHours.Left := ScreenPt.X + TpctPanel(TcxLabel(PopupMenu1.PopupComponent).Parent).Width;
  frmSplitHours.InstallerName := TcxLabel(PopupMenu1.PopupComponent).Caption;

  if frmSplitHours.ShowModal = mrOk then
  begin
    iHours1 := frmSplitHours.Hours1;
    iHours2 := frmSplitHours.Hours2;

    // update lbl text
    TpctLabel(PopupMenu1.PopupComponent).Hours := iHours1;
    TpctLabel(PopupMenu1.PopupComponent).Caption := TpctLabel(PopupMenu1.PopupComponent).InstallerName+' ('+IntToStr(iHours1)+')';

    // Create A New Employee
    {$region  'Copy Employee Panel}
    aCopyEmployee := TpctPanel.Create(Self);
    aCopyEmployee.Parent := aEmployee.Parent;
    aCopyEmployee.Name := aEmployee.Name+'_1';
    aCopyEmployee.RowID := aEmployee.RowID;
    aCopyEmployee.CrewID := aEmployee.CrewID;
    aCopyEmployee.JobID := aEmployee.JobID;
    aCopyEmployee.BadgeNumber := aEmployee.BadgeNumber;
    aCopyEmployee.Tag := aEmployee.Tag+1;
    aCopyEmployee.Align := pnlTemplateEmployee.Align;
    aCopyEmployee.Frame := pnlTemplateEmployee.Frame;
    aCopyEmployee.Height := pnlTemplateEmployee.Height;

      {$region 'Employee Label'}
      for var i := 0 to aEmployee.ControlCount - 1 do
      begin
        if aEmployee.Controls[i] is TpctLabel then
        begin
          aLabel := TpctLabel(aEmployee.Controls[i]);
        end;
      end;

      lblEmployee := TpctLabel.Create(Self);
      lblEmployee.Parent := aCopyEmployee;
      lblEmployee.Name := aLabel.Name+ '_1';
      lblEmployee.Align := aLabel.Align;
      lblEmployee.Height := aLabel.Height;
      lblEmployee.Properties.Alignment.Horz := aLabel.Properties.Alignment.Horz;
      lblEmployee.Properties.Alignment.Vert := aLabel.Properties.Alignment.Vert;
      lblEmployee.Properties.WordWrap := aLabel.Properties.WordWrap;
      lblEmployee.RowID := aEmployee.RowID;
      lblEmployee.CrewID := aEmployee.CrewID;
      lblEmployee.JobID := aEmployee.JobID;
      lblEmployee.BadgeNumber := aEmployee.BadgeNumber;
      lblEmployee.Hours := iHours2;
      lblEmployee.Caption := aLabel.InstallerName  +' ('+IntToStr(iHours2)+')';;
      lblEmployee.Style.Color := aLabel.Style.Color;
      lblEmployee.Style.Font := aLabel.Style.Font;
      lblEmployee.OnClick := LabelOnClick;
      lblEmployee.OnMouseDown := DraggableLabelMouseDown;
      lblEmployee.OnDragOver := LabelDragOverEmployee;
      lblEmployee.OnDragDrop := LabelDragDropEmployee;
      lblEmployee.PopupMenu := PopupMenu1;
      {$endregion}
    {$endregion}
  end;

end;

procedure TfrmInstallersSchedule.Vacation1Click(Sender: TObject);
var
  iRowID, iJobID, iBadgeNumber: integer;
  Employees: TpctPanel;
begin
  inherited;
  iRowID := TpctLabel(PopupMenu1.PopupComponent).RowID;
  iJobID := TpctLabel(PopupMenu1.PopupComponent).JobID;
  iBadgeNumber := TpctLabel(PopupMenu1.PopupComponent).BadgeNumber;
  TpctLabel(PopupMenu1.PopupComponent).Comments := 'Vacation';
  TpctLabel(PopupMenu1.PopupComponent).Style.Color := styVacation.Color;
end;

procedure TfrmInstallersSchedule.Vacation2Click(Sender: TObject);
var
  iRowID, iJobID, iBadgeNumber: integer;
  Employees: TpctPanel;
begin
  inherited;
  iRowID := TpctLabel(PopupMenu1.PopupComponent).RowID;
  iJobID := TpctLabel(PopupMenu1.PopupComponent).JobID;
  iBadgeNumber := TpctLabel(PopupMenu1.PopupComponent).BadgeNumber;
  TpctLabel(PopupMenu1.PopupComponent).Comments := 'Sick';
  TpctLabel(PopupMenu1.PopupComponent).Style.Color := stySick.Color;

//  Employees := TpctPanel(FindComponent('pnlEmployees_'+IntToStr(iRowID+'_11'));

end;

end.


