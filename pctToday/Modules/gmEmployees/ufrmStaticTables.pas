unit ufrmStaticTables;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, Vcl.StdCtrls,
  cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  Vcl.Menus, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, System.ImageList, Vcl.ImgList, cxImageList,
  Vcl.PlatformDefaultStyleActnCtrls, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, System.UITypes, cxCurrencyEdit,
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxUIAClasses;

type
  TfrmStaticTables = class(TForm)
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsStatus: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatic: TcxGrid;
    lvJobTitles: TcxGridLevel;
    lvEvalType: TcxGridLevel;
    lvDepartment: TcxGridLevel;
    tvJobTitles: TcxGridDBTableView;
    tvEvalType: TcxGridDBTableView;
    tvDepartment: TcxGridDBTableView;
    dsDepartment: TDataSource;
    dsJobTitles: TDataSource;
    dsEvalType: TDataSource;
    tvStatusID: TcxGridDBColumn;
    tvStatusDescription: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    cxStyle9: TcxStyle;
    cxStyle10: TcxStyle;
    cxStyle11: TcxStyle;
    cxStyle12: TcxStyle;
    cxStyle13: TcxStyle;
    cxStyle14: TcxStyle;
    tvJobTitlesID: TcxGridDBColumn;
    tvJobTitlesDescription: TcxGridDBColumn;
    tvEvalTypeID: TcxGridDBColumn;
    tvEvalTypeDescription: TcxGridDBColumn;
    tvDepartmentID: TcxGridDBColumn;
    tvDepartmentDescription: TcxGridDBColumn;
    tvEvalTypeTimePeriod: TcxGridDBColumn;
    tvDepartmentSuperVisorID: TcxGridDBColumn;
    datStatus: TFDQuery;
    datJobTitles: TFDQuery;
    datEvalType: TFDQuery;
    datDepartment: TFDQuery;
    datLocations: TFDQuery;
    dsLocation: TDataSource;
    lvLocations: TcxGridLevel;
    tvLocations: TcxGridDBTableView;
    tvLocationsID: TcxGridDBColumn;
    tvLocationsDescription: TcxGridDBColumn;
    datEEOC: TFDQuery;
    dsEEOC: TDataSource;
    lvEEOC: TcxGridLevel;
    tvEEOC: TcxGridDBTableView;
    tvEEOCID: TcxGridDBColumn;
    tvEEOCDescription: TcxGridDBColumn;
    datWorkerCategories: TFDQuery;
    dsWorkerCategories: TDataSource;
    lvWorkerCategories: TcxGridLevel;
    tvWorkerCategories: TcxGridDBTableView;
    tvWorkerCategoriesID: TcxGridDBColumn;
    tvWorkerCategoriesDescription: TcxGridDBColumn;
    datMainDepartments: TFDQuery;
    dsMainDepartments: TDataSource;
    lvMainDepts: TcxGridLevel;
    tvMainDepts: TcxGridDBTableView;
    tvMainDeptsID: TcxGridDBColumn;
    tvMainDeptsDescription: TcxGridDBColumn;
    tvDepartmentMainDepartmentID: TcxGridDBColumn;
    lvTermReasons: TcxGridLevel;
    tvTermReasons: TcxGridDBTableView;
    datTermReason: TFDQuery;
    dsTermReason: TDataSource;
    tvTermReasonsID: TcxGridDBColumn;
    tvTermReasonsReason: TcxGridDBColumn;
    datNoticeTypes: TFDQuery;
    dsNoticeTypes: TDataSource;
    lvNoticeTypes: TcxGridLevel;
    tvNoticeTypes: TcxGridDBTableView;
    tvNoticeTypesID: TcxGridDBColumn;
    tvNoticeTypesWarningType: TcxGridDBColumn;
    lvMileStones: TcxGridLevel;
    tvMileStones: TcxGridDBTableView;
    datMileStones: TFDQuery;
    dsMileStones: TDataSource;
    tvMileStonesID: TcxGridDBColumn;
    tvMileStonesYears: TcxGridDBColumn;
    tvMileStonesDescription: TcxGridDBColumn;
    tvDepartmentMFGDepartmentName: TcxGridDBColumn;
    tvDepartmentFriendlyName: TcxGridDBColumn;
    lvPremiumPayReasons: TcxGridLevel;
    tvPremiumPayReasons: TcxGridDBTableView;
    datPremiumPayReasons: TFDQuery;
    dsPremiumPayReasons: TDataSource;
    tvPremiumPayReasonsID: TcxGridDBColumn;
    tvPremiumPayReasonsDescription: TcxGridDBColumn;
    datPhoneListDepartments: TFDQuery;
    dsPhoneListDepartments: TDataSource;
    lvPhoneListDepartments: TcxGridLevel;
    tvPhoneListDepartments: TcxGridDBTableView;
    tvPhoneListDepartmentsID: TcxGridDBColumn;
    tvPhoneListDepartmentsDescription: TcxGridDBColumn;
    tvPhoneListDepartmentsSortOrder: TcxGridDBColumn;
    lvIntDepartment: TcxGridLevel;
    tvIntDepartment: TcxGridDBTableView;
    datIntermediateDepartments: TFDQuery;
    dsIntermediateDepartments: TDataSource;
    tvIntDepartmentID: TcxGridDBColumn;
    tvIntDepartmentDescription: TcxGridDBColumn;
    tvDepartmentIntermediateDepartmentID: TcxGridDBColumn;
    procedure grdStaticActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
    procedure PostAll;
    procedure SaveAll;
    procedure CancelAll;
    procedure CancelStatus;
    procedure CancelPosition;
    procedure CancelEvalType;
    procedure CancelMainDepartments;
    procedure CancelDepartment;
    procedure CancelLocations;
    procedure CancelEEOC;
    procedure CancelWorkerCategories;
    procedure CancelTermReason;
    procedure CancelNoticeTypes;
    procedure CancelMileStones;
    procedure CancelPremiumPayReasons;
    procedure CancelPhoneListDepartments;
    procedure CancelIntermediateDepartments;
    procedure CancelJobTitles;
    procedure SaveStatus;
    procedure SavePosition;
    procedure SaveEvalType;
    procedure SaveMainDepartments;
    procedure SaveDepartment;
    procedure SaveLocations;
    procedure SaveEEOC;
    procedure SaveWorkerCategories;
    procedure SaveTermReason;
    procedure SaveNoticeTypes;
    procedure SaveMilestones;
    procedure SavePremiumPayReasons;
    procedure SavePhoneListDepartments;
    procedure SaveIntermediateDepartments;
    procedure SaveJobTitles;
    procedure OpenLookups;
  public
    { Public declarations }
  end;

var
  frmStaticTables: TfrmStaticTables;

implementation

{$R *.dfm}

uses udmEmployees;

{ TfrmStaticTables }

procedure TfrmStaticTables.acCancelExecute(Sender: TObject);
begin
  CancelAll;
end;

procedure TfrmStaticTables.acNewExecute(Sender: TObject);
begin
  SaveAll;
  if grdStatic.ActiveLevel = lvStatus then datStatus.Insert;
  if grdStatic.ActiveLevel = lvJobTitles then datJobTitles.Insert;
  if grdStatic.ActiveLevel = lvEvalType then datEvalType.Insert;
  if grdStatic.ActiveLevel = lvMainDepts then datMainDepartments.Insert;
  if grdStatic.ActiveLevel = lvIntDepartment then datIntermediateDepartments.Insert;
  if grdStatic.ActiveLevel = lvDepartment then datDepartment.Insert;
  if grdStatic.ActiveLevel = lvLocations then datLocations.INsert;
  if grdStatic.ActiveLevel = lvEEOC then datEEOC.Insert;
  if grdStatic.ActiveLevel = lvWorkerCategories then datWorkerCategories.Insert;
  if grdStatic.ActiveLevel = lvTermReasons then datTermReason.Insert;
  if grdStatic.ActiveLevel = lvNoticeTypes then datNoticeTypes.Insert;
  if grdStatic.ActiveLevel = lvMilestones then datMilestones.Insert;
  if grdStatic.ActiveLevel = lvPremiumPayReasons then datPremiumPayReasons.Insert;
  if grdStatic.ActiveLevel = lvPhoneListDepartments then datPhoneListDepartments.Insert;
end;

procedure TfrmStaticTables.acSaveExecute(Sender: TObject);
begin
  SaveAll;
end;

procedure TfrmStaticTables.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datStatus.Active and ((datStatus.State in [dsEdit, dsinsert]))) or
     (datJobTitles.Active and ((datJobTitles.State in [dsEdit, dsinsert]))) or
      (datMainDepartments.Active and ((datMainDepartments.State in [dsEdit, dsinsert]))) or
       (datDepartment.Active and ((datDepartment.State in [dsEdit, dsinsert]))) or
        (datEvalType.Active and ((datEvalType.State in [dsEdit, dsinsert]))) or
         (datLocations.Active and ((datLocations.State in [dsEdit, dsinsert]))) or
          (datEEOC.Active and ((datEEOC.State in [dsEdit, dsinsert]))) or
           (datWorkerCategories.Active and ((datWorkerCategories.State in [dsEdit, dsinsert]))) or
            (datTermReason.Active and ((datTermReason.State in [dsEdit, dsinsert]))) or
             (datNoticeTypes.Active and ((datNoticeTypes.State in [dsEdit, dsinsert]))) or
              (datMilestones.Active and ((datMilestones.State in [dsEdit, dsinsert]))) or
               (datPremiumPayReasons.Active and ((datPremiumPayReasons.State in [dsEdit, dsinsert]))) or
                (datPhoneListDepartments.Active and ((datPhoneListDepartments.State in [dsEdit, dsinsert]))) or
                 (datIntermediateDepartments.Active and ((datIntermediateDepartments.State in [dsEdit, dsinsert])));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmStaticTables.CancelAll;
begin
  CancelStatus;
  CancelPosition;
  CancelEvalType;
  CancelDepartment;
  CancelLocations;
  CancelEEOC;
  CancelWorkerCategories;
  CancelTermReason;
  CancelNoticeTypes;
  CancelMilestones;
  CancelPremiumPayReasons;
  CancelPhoneListDepartments;
  CancelIntermediateDepartments;
  CancelJobTitles;
end;

procedure TfrmStaticTables.CancelEEOC;
begin
  datEEOC.Cancel;
end;

procedure TfrmStaticTables.CancelEvalType;
begin
  datEvalType.Cancel;;
end;

procedure TfrmStaticTables.CancelIntermediateDepartments;
begin
  datIntermediateDepartments.Cancel;
end;

procedure TfrmStaticTables.CancelJobTitles;
begin
  datJobTitles.Cancel;
end;

procedure TfrmStaticTables.CancelLocations;
begin
  datLocations.Cancel;
end;

procedure TfrmStaticTables.CancelMainDepartments;
begin
  datMainDepartments.Cancel;
end;

procedure TfrmStaticTables.CancelMileStones;
begin
  datMilestones.Cancel;
end;

procedure TfrmStaticTables.CancelPhoneListDepartments;
begin
  datPhoneListDepartments.Cancel;
end;

procedure TfrmStaticTables.CancelPosition;
begin
  datEvalType.Cancel;
end;

procedure TfrmStaticTables.CancelPremiumPayReasons;
begin
  datPremiumPayReasons.Cancel;
end;

procedure TfrmStaticTables.CancelDepartment;
begin
  datDepartment.Cancel;
end;

procedure TfrmStaticTables.CancelStatus;
begin
  datStatus.Cancel;
end;

procedure TfrmStaticTables.CancelTermReason;
begin
  datTermReason.Cancel;
end;

procedure TfrmStaticTables.CancelNoticeTypes;
begin
  datNoticeTypes.Cancel;
end;

procedure TfrmStaticTables.CancelWorkerCategories;
begin
  datWorkerCategories.Cancel;
end;

procedure TfrmStaticTables.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  PostAll;
  if (datStatus.State in [dsEdit, dsinsert]) or
      (datJobTitles.State in [dsEdit, dsinsert]) or
       (datEvalType.State in [dsEdit, dsinsert]) or
        (datMainDepartments.State in [dsEdit, dsinsert]) or
         (datDepartment.State in [dsEdit, dsinsert]) or
          (datLocations.State in [dsEdit, dsinsert]) or
           (datEEOC.State in [dsEdit, dsinsert]) or
            (datWorkerCategories.State in [dsEdit, dsinsert]) or
             (datTermReason.State in [dsEdit, dsinsert]) or
              (datNoticeTypes.State in [dsEdit, dsinsert]) or
               (datMilestones.State in [dsEdit, dsinsert]) or
                (datPremiumPayReasons.State in [dsEdit,dsInsert]) or
                 (datPhoneListDepartments.State in [dsEdit,dsInsert]) or
                  (datIntermediateDepartments.State in [dsEdit,dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveAll;
    end
    else
    begin
      CancelAll;
    end;
  end;
end;

procedure TfrmStaticTables.FormShow(Sender: TObject);
begin
  OpenLookups;
  datStatus.Close;
  datStatus.Open();
end;

procedure TfrmStaticTables.grdStaticActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  PostAll;
  if ALevel = lvStatus then
  begin
    if not(datStatus.Active) then
      datStatus.Open()
    else
      PostAll;
  end;

  if ALevel = lvJobTitles then
  begin
    OpenLookups;
    if not(datJobTitles.Active) then
      datJobTitles.Open()
    else
      PostAll;
  end;

  if ALevel = lvEvalType then
  begin
    if not(datEvalType.Active) then
      datEvalType.Open()
    else
      PostAll;
  end;

  if ALevel = lvMainDepts then
  begin
    if not(datMainDepartments.Active) then
      datMainDepartments.Open()
    else
      PostAll;
  end;

  if ALevel = lvDepartment then
  begin
    if not(datMainDepartments.Active) then datMainDepartments.Open();
    if not(datDepartment.Active) then
      datDepartment.Open()
    else
      PostAll;
  end;

  if ALevel = lvLocations then
  begin
    if not(datLocations.Active) then
      datLocations.Open()
    else
      PostAll;
  end;

  if ALevel = lvEEOC then
  begin
    if not(datEEOC.Active) then
      datEEOC.Open()
    else
      PostAll;
  end;

  if ALevel = lvWorkerCategories then
  begin
    if not(datWorkerCategories.Active) then
      datWorkerCategories.Open()
    else
      PostAll;
  end;

  if ALevel = lvTermReasons then
  begin
    if not(datTermReason.Active) then
      datTermReason.Open()
    else
      PostAll;
  end;

  if ALevel = lvNoticeTypes then
  begin
    if not(datNoticeTypes.Active) then
      datNoticeTypes.Open()
    else
      PostAll;
  end;

  if ALevel = lvMilestones then
  begin
    if not(datMilestones.Active) then
      datMilestones.Open()
    else
      PostAll;
  end;

  if ALevel = lvPremiumPayReasons then
  begin
    if not(datPremiumPayReasons.Active) then
      datPremiumPayReasons.Open()
    else
      PostAll;
  end;

  if ALevel = lvPhoneListDepartments then
  begin
    if not(datPhoneListDepartments.Active) then
      datPhoneListDepartments.Open()
    else
      PostAll;
  end;

  if ALevel = lvIntDepartment then
  begin
    if not(datIntermediateDepartments.Active) then
      datIntermediateDepartments.Open()
    else
      PostAll;
  end;
end;

procedure TfrmStaticTables.OpenLookups;
begin
  dmEmployees.qryEmployees.Close;
  dmEmployees.qryEmployees.Open();

  dmEmployees.qryDepartments.Close;
  dmEmployees.qryDepartments.Open();
end;

procedure TfrmStaticTables.PostAll;
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  if datJobTitles.State in [dsEdit, dsInsert] then datJobTitles.Post;
  if datEvalType.State in [dsEdit, dsInsert] then datEvalType.Post;
  if datMainDepartments.State in [dsEdit, dsInsert] then datMainDepartments.Post;
  if datDepartment.State in [dsEdit, dsInsert] then datDepartment.Post;
  if datLocations.State in [dsEdit, dsInsert] then datLocations.Post;
  if datEEOC.State in [dsEdit, dsInsert] then datEEOC.Post;
  if datWorkerCategories.State in [dsEdit, dsInsert] then datWorkerCategories.Post;
  if datTermReason.State in [dsEdit, dsInsert] then datTermReason.Post;
  if datNoticeTypes.State in [dsEdit, dsInsert] then datNoticeTypes.Post;
  if datMilestones.State in [dsEdit, dsInsert] then datMilestones.Post;
  if datPremiumPayReasons.State in [dsEdit, dsInsert] then datPremiumPayReasons.Post;
  if datPhoneListDepartments.State in [dsEdit, dsInsert] then datPhoneListDepartments.Post;
  if datIntermediateDepartments.State in [dsEdit, dsInsert] then datIntermediateDepartments.Post;
end;

procedure TfrmStaticTables.SaveAll;
begin
  SaveStatus;
  SavePosition;
  SaveEvalType;
  SaveMainDepartments;
  SaveDepartment;
  SaveLocations;
  SaveEEOC;
  SaveWorkerCategories;
  SaveTermReason;
  SaveNoticeTypes;
  SaveMilestones;
  SavePremiumPayReasons;
  SavePhoneListDepartments;
  SaveIntermediateDepartments;
  SaveJobTitles;
end;

procedure TfrmStaticTables.SaveEEOC;
begin
  if datEEOC.State in [dsEdit, dsInsert] then datEEOC.Post;
end;

procedure TfrmStaticTables.SaveEvalType;
begin
  if datEvalType.State in [dsEdit, dsInsert] then datEvalType.Post;
end;

procedure TfrmStaticTables.SaveIntermediateDepartments;
begin
  if datIntermediateDepartments.State in [dsEdit, dsInsert] then datIntermediateDepartments.Post;
end;

procedure TfrmStaticTables.SaveJobTitles;
begin
  if datJobTitles.State in [dsEdit, dsInsert] then datJobTitles.Post;
end;

procedure TfrmStaticTables.SaveLocations;
begin
  if datLocations.State in [dsEdit, dsInsert] then datLocations.Post;
end;

procedure TfrmStaticTables.SaveMainDepartments;
begin
  if datMainDepartments.State in [dsEdit, dsInsert] then datMainDepartments.Post;
end;

procedure TfrmStaticTables.SaveMilestones;
begin
  if datMilestones.State in [dsEdit, dsInsert] then datMilestones.Post;
end;

procedure TfrmStaticTables.SavePhoneListDepartments;
begin
  if datPhoneListDepartments.State in [dsEdit, dsInsert] then datPhoneListDepartments.Post;
end;

procedure TfrmStaticTables.SavePosition;
begin
  if datJobTitles.State in [dsEdit, dsInsert] then datJobTitles.Post;
end;

procedure TfrmStaticTables.SavePremiumPayReasons;
begin
  if datPremiumPayReasons.State in [dsEdit, dsInsert] then datPremiumPayReasons.Post;
end;

procedure TfrmStaticTables.SaveDepartment;
begin
  if datDepartment.State in [dsEdit, dsInsert] then datDepartment.Post;
end;

procedure TfrmStaticTables.SaveStatus;
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
end;

procedure TfrmStaticTables.SaveTermReason;
begin
  if datTermReason.State in [dsEdit, dsInsert] then datTermReason.Post;
end;

procedure TfrmStaticTables.SaveNoticeTypes;
begin
  if datNoticeTypes.State in [dsEdit, dsInsert] then datNoticeTypes.Post;
end;

procedure TfrmStaticTables.SaveWorkerCategories;
begin
  if datWorkerCategories.State in [dsEdit, dsInsert] then datWorkerCategories.Post;
end;

end.
