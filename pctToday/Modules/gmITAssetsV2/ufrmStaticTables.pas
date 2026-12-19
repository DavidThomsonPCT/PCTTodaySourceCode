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
  Vcl.PlatformDefaultStyleActnCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, System.UITypes, cxCurrencyEdit,
  cxBlobEdit, cxCalendar;

type
  TfrmStaticTables = class(TForm)
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datStatus: TFDQuery;
    dsStatus: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatic: TcxGrid;
    lvLocation: TcxGridLevel;
    lvCameraType: TcxGridLevel;
    lvPhoneTabletType: TcxGridLevel;
    tvLocation: TcxGridDBTableView;
    tvCameraType: TcxGridDBTableView;
    tvPhoneTabletType: TcxGridDBTableView;
    datPhoneTabletType: TFDQuery;
    dsPhoneTabletType: TDataSource;
    datLocation: TFDQuery;
    dsLocation: TDataSource;
    datCameraType: TFDQuery;
    dsCameraType: TDataSource;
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
    tvLocationID: TcxGridDBColumn;
    tvLocationDescription: TcxGridDBColumn;
    tvCameraTypeID: TcxGridDBColumn;
    tvCameraTypeDescription: TcxGridDBColumn;
    tvPhoneTabletTypeID: TcxGridDBColumn;
    tvPhoneTabletTypeDescription: TcxGridDBColumn;
    lvComputerType: TcxGridLevel;
    tvComputerType: TcxGridDBTableView;
    datComputerType: TFDQuery;
    dsComputerType: TDataSource;
    tvComputerTypeID: TcxGridDBColumn;
    tvComputerTypeDescription: TcxGridDBColumn;
    lvNetworkType: TcxGridLevel;
    tvNetworkType: TcxGridDBTableView;
    datNetworkType: TFDQuery;
    dsNetworkType: TDataSource;
    tvNetworkTypeID: TcxGridDBColumn;
    tvNetworkTypeDescription: TcxGridDBColumn;
    lvImages: TcxGridLevel;
    tvImages: TcxGridDBTableView;
    datImages: TFDQuery;
    dsImages: TDataSource;
    tvImagesID: TcxGridDBColumn;
    tvImagesModel: TcxGridDBColumn;
    tvImagesDescription: TcxGridDBColumn;
    tvImagesCreatedBy: TcxGridDBColumn;
    tvImagesCreatedDate: TcxGridDBColumn;
    dateWasteReason: TFDQuery;
    dseWasteReason: TDataSource;
    lveWaste: TcxGridLevel;
    tveWaste: TcxGridDBTableView;
    tveWasteID: TcxGridDBColumn;
    tveWasteReason: TcxGridDBColumn;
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
    procedure OpenLookUps;
    procedure PostAll;
    procedure SaveAll;
    procedure CancelAll;
    procedure CancelStatus;
    procedure CancelLocation;
    procedure CancelCameraType;
    procedure CancelPhoneTablet;
    procedure CancelComputerType;
    procedure CancelNetworkType;
    procedure CancelImages;
    procedure CanceleWasteReason;
    procedure SaveStatus;
    procedure SaveLocation;
    procedure SaveCameraType;
    procedure SavePhoneTablet;
    procedure SaveComputerType;
    procedure SaveNetworkType;
    procedure SaveImages;
    procedure SaveeWasteReason;
  public
    { Public declarations }
  end;

var
  frmStaticTables: TfrmStaticTables;

implementation

{$R *.dfm}

uses udmAssets;

{ TfrmStaticTables }

procedure TfrmStaticTables.acCancelExecute(Sender: TObject);
begin
  CancelAll;
end;

procedure TfrmStaticTables.acNewExecute(Sender: TObject);
begin
  SaveAll;
  if grdStatic.ActiveLevel = lvStatus then datStatus.Insert;
  if grdStatic.ActiveLevel = lvLocation then datLocation.Insert;
  if grdStatic.ActiveLevel = lvCameraType then datCameraType.Insert;
  if grdStatic.ActiveLevel = lvPhoneTabletType then datPhoneTabletType.Insert;
  if grdStatic.ActiveLevel = lvComputerType then datComputerType.Insert;
  if grdStatic.ActiveLevel = lvNetworkType then datNetworkType.Insert;
  if grdStatic.ActiveLevel = lvImages then datImages.Insert;
  if grdStatic.ActiveLevel = lvImages then dateWasteReason.Insert;
end;

procedure TfrmStaticTables.acSaveExecute(Sender: TObject);
begin
  SaveAll;
end;

procedure TfrmStaticTables.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datStatus.Active and
      ((datStatus.State in [dsEdit, dsinsert]) or (datStatus.ChangeCount > 0))) or

    (datLocation.Active and
      ((datLocation.State in [dsEdit, dsinsert]) or (datLocation.ChangeCount > 0))) or

    (datPhoneTabletType.Active and
      ((datPhoneTabletType.State in [dsEdit, dsinsert]) or (datPhoneTabletType.ChangeCount > 0))) or

    (datCameraType.Active and
      ((datCameraType.State in [dsEdit, dsinsert]) or (datCameraType.ChangeCount > 0))) or

    (datComputerType.Active and
      ((datComputerType.State in [dsEdit, dsinsert]) or (datComputerType.ChangeCount > 0))) or

    (datNetworkType.Active and
      ((datNetworkType.State in [dsEdit, dsinsert]) or (datNetworkType.ChangeCount > 0))) or

    (datImages.Active and
      ((datImages.State in [dsEdit, dsinsert]) or (datImages.ChangeCount > 0))) or

    (dateWasteReason.Active and
      ((dateWasteReason.State in [dsEdit, dsinsert]) or (dateWasteReason.ChangeCount > 0)));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmStaticTables.CancelAll;
begin
  PostAll;
  CancelStatus;
  CancelLocation;
  CancelCameraType;
  CancelPhoneTablet;
  CancelNetworkType;
  CancelComputerType;
  CancelImages;
  CanceleWasteReason;
end;

procedure TfrmStaticTables.CancelCameraType;
begin
  if datCameraType.ChangeCount > 0 then datCameraType.CancelUpdates;
end;

procedure TfrmStaticTables.CancelNetworkType;
begin
  if datNetworkType.ChangeCount > 0 then datNetworkType.CancelUpdates;
end;

procedure TfrmStaticTables.CancelLocation;
begin
  if datCameraType.ChangeCount > 0 then datCameraType.CancelUpdates;
end;

procedure TfrmStaticTables.CancelComputerType;
begin
  if datComputerType.ChangeCount > 0 then datComputerType.CancelUpdates;
end;

procedure TfrmStaticTables.CanceleWasteReason;
begin
  if dateWasteReason.ChangeCount > 0 then dateWasteReason.CancelUpdates;
end;

procedure TfrmStaticTables.CancelImages;
begin
  if datImages.ChangeCount > 0 then datImages.CancelUpdates;
end;

procedure TfrmStaticTables.CancelPhoneTablet;
begin
  if datPhoneTabletType.ChangeCount > 0 then datPhoneTabletType.CancelUpdates;
end;

procedure TfrmStaticTables.CancelStatus;
begin
  if datStatus.ChangeCount > 0 then datStatus.CancelUpdates;
end;

procedure TfrmStaticTables.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  PostAll;
  if (datStatus.ChangeCount > 0) or
      (datLocation.ChangeCount > 0) or
       (datCameraType.ChangeCount > 0) or
        (datPhoneTabletType.ChangeCount > 0) or
         (datNetworkType.ChangeCount > 0) or
          (datImages.ChangeCount > 0) or
           (dateWasteReason.ChangeCount > 0) then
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

  if ALevel = lvLocation then
  begin
    if not(datLocation.Active) then
      datLocation.Open()
    else
      PostAll;
  end;

  if ALevel = lvCameraType then
  begin
    if not(datCameraType.Active) then
      datCameraType.Open()
    else
      PostAll;
  end;

  if ALevel = lvPhoneTabletType then
  begin
    if not(datPhoneTabletType.Active) then
      datPhoneTabletType.Open()
    else
      PostAll;
  end;

  if ALevel = lvNetworkType then
  begin
    if not(datNetworkType.Active) then
      datNetworkType.Open()
    else
      PostAll;
  end;

  if ALevel = lvNetworkType then
  begin
    if not(datNetworkType.Active) then
      datNetworkType.Open()
    else
      PostAll;
  end;

  if ALevel = lvComputerType then
  begin
    if not(datComputerType.Active) then
      datComputerType.Open()
    else
      PostAll;
  end;

  if ALevel = lvImages then
  begin
    if not(datImages.Active) then
      datImages.Open()
    else
      PostAll;
  end;

  if ALevel = lveWaste then
  begin
    if not(dateWasteReason.Active) then
      dateWasteReason.Open()
    else
      PostAll;
  end;
end;

procedure TfrmStaticTables.OpenLookUps;
begin
  dmAssets.qryModels.Close;
  dmAssets.qryModels.Open();

  dmAssets.qryActiveITEmployees.Close;
  dmAssets.qryActiveITEmployees.Open();
end;

procedure TfrmStaticTables.PostAll;
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  if datLocation.State in [dsEdit, dsInsert] then datLocation.Post;
  if datCameraType.State in [dsEdit, dsInsert] then datCameraType.Post;
  if datPhoneTabletType.State in [dsEdit, dsInsert] then datPhoneTabletType.Post;
  if datNetworkType.State in [dsEdit, dsInsert] then datNetworkType.Post;
  if datComputerType.State in [dsEdit, dsInsert] then datComputerType.Post;
  if datImages.State in [dsEdit, dsInsert] then datImages.Post;
  if dateWasteReason.State in [dsEdit, dsInsert] then dateWasteReason.Post;
end;

procedure TfrmStaticTables.SaveAll;
begin
  PostAll;
  SaveStatus;
  SaveLocation;
  SaveCameraType;
  SavePhoneTablet;
  SaveNetworkType;
  SaveComputerType;
  SaveImages;
  SaveeWasteReason;
end;

procedure TfrmStaticTables.SaveCameraType;
var
  iErrors: integer;
begin
  if datCameraType.State in [dsEdit, dsInsert] then datCameraType.Post;
  if datCameraType.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := datCameraType.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCameraType.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

procedure TfrmStaticTables.SaveNetworkType;
var
  iErrors: integer;
begin
  if datNetworkType.State in [dsEdit, dsInsert] then datNetworkType.Post;
  if datNetworkType.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := datNetworkType.ApplyUpdates;
    if iErrors = 0 then
    begin
      datNetworkType.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

procedure TfrmStaticTables.SaveLocation;
var
  iErrors: integer;
begin
  if datLocation.State in [dsEdit, dsInsert] then datLocation.Post;
  if datLocation.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := datLocation.ApplyUpdates;
    if iErrors = 0 then
    begin
      datLocation.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

procedure TfrmStaticTables.SaveComputerType;
var
  iErrors: integer;
begin
  if datComputerType.State in [dsEdit, dsInsert] then datComputerType.Post;
  if datComputerType.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := datComputerType.ApplyUpdates;
    if iErrors = 0 then
    begin
      datComputerType.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

procedure TfrmStaticTables.SaveeWasteReason;
var
  iErrors: integer;
begin
  if dateWasteReason.State in [dsEdit, dsInsert] then dateWasteReason.Post;
  if dateWasteReason.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := dateWasteReason.ApplyUpdates;
    if iErrors = 0 then
    begin
      dateWasteReason.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

procedure TfrmStaticTables.SaveImages;
var
  iErrors: integer;
begin
  if datImages.State in [dsEdit, dsInsert] then datImages.Post;
  if datImages.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := datImages.ApplyUpdates;
    if iErrors = 0 then
    begin
      datImages.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

procedure TfrmStaticTables.SavePhoneTablet;
var
  iErrors: integer;
begin
  if datPhoneTabletType.State in [dsEdit, dsInsert] then datPhoneTabletType.Post;
  if datPhoneTabletType.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := datPhoneTabletType.ApplyUpdates;
    if iErrors = 0 then
    begin
      datPhoneTabletType.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

procedure TfrmStaticTables.SaveStatus;
var
  iErrors: integer;
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  if datStatus.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := datStatus.ApplyUpdates;
    if iErrors = 0 then
    begin
      datStatus.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

end.
