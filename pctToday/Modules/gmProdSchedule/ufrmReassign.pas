unit ufrmReassign;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxHyperLinkEdit,
  cxDBEdit, cxLabel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.Actions,
  Vcl.ActnList, Data.DB, Data.Win.ADODB, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.UITypes, Vcl.Menus,
  Vcl.StdCtrls, cxButtons;

type
  TfrmReassign = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryProject: TADODataSet;
    dsProject: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    edtCategory: TcxTextEdit;
    cbVersions: TcxDBLookupComboBox;
    datShareHolders: TADODataSet;
    dsShareHolders: TDataSource;
    qryVersions: TADODataSet;
    dsVersions: TDataSource;
    acNew: TAction;
    btnNew: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datShareHoldersBeforePost(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
  private
    FPCOID: integer;
    FProjectID: integer;
    FCategory: String;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property PCOID: integer read FPCOID write FPCOID;
    property ProjectID: integer read FProjectID write FProjectID;
    property Category: String read FCategory write FCategory;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmReassign: TfrmReassign;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmContractAddendumDEF, ufrmPlanOptionsPricingDEF,
  ufrmApprovedDrawingsDEF, ufrmMerchandisingDrawingsDEF, ufrmAPCSpecificationsDEF,
  ufrmBuyerOptionsProgramDEF, ufrmMasterCabinetFileDEF, ufrmMasterContractDEF,
  ufrmFieldMeasureBooksDEF;

procedure TfrmReassign.acCancelExecute(Sender: TObject);
begin
  datShareHolders.Cancel;
  Close;
end;

procedure TfrmReassign.acNewExecute(Sender: TObject);
var
  frmContractAddendumDEF: TfrmContractAddendumDEF;
  frmPlanOptionsPricingDEF: TfrmPlanOptionsPricingDEF;
  frmApprovedDrawingsDEF: TfrmApprovedDrawingsDEF;
  frmMerchandisingDrawingsDEF: TfrmMerchandisingDrawingsDEF;
  frmAPCSpecificationsDEF: TfrmAPCSpecificationsDEF;
  frmBuyerOptionsProgramDEF: TfrmBuyerOptionsProgramDEF;
  frmMasterCabinetFileDEF: TfrmMasterCabinetFileDEF;
  frmMasterContractDEF: TfrmMasterContractDEF;
  frmFieldMeasureBooksDEF: TfrmFieldMeasureBooksDEF;
begin
    {$region 'Contract Addendum'}
    if FCategory = 'ContractAddendumVersionStatus' then
    begin
      frmContractAddendumDEF := TfrmContractAddendumDEF.Create(Self);
      try
        frmContractAddendumDEF.ProjectID := FProjectID;
        frmContractAddendumDEF.ContractAddendumID := 0;
        frmContractAddendumDEF.UserID := FUserID;
        frmContractAddendumDEF.ShowModal;
      finally
        frmContractAddendumDEF.Release;
        Close;
      end;
    end
    else
    {$endregion}

    {$region 'Options Pricing'}
    if FCategory = 'OptionsPricingVersionStatus' then
    begin
      frmPlanOptionsPricingDEF := TfrmPlanOptionsPricingDEF.Create(Self);
      try
        frmPlanOptionsPricingDEF.ProjectID := FProjectID;
        frmPlanOptionsPricingDEF.OptionsPricingID := 0;
        frmPlanOptionsPricingDEF.UserID := FUserID;
        frmPlanOptionsPricingDEF.ShowModal;
      finally
        frmPlanOptionsPricingDEF.Release;
        Close;
      end;
    end
    else
    {$endregion}

    {$region 'Approved Drawings'}
    if FCategory = 'ApprovedDrawingsVersionStatus' then
    begin
      frmApprovedDrawingsDEF := TfrmApprovedDrawingsDEF.Create(Self);
      try
        frmApprovedDrawingsDEF.ProjectID := FProjectID;
        frmApprovedDrawingsDEF.ApprovedDrawingsID := 0;
        frmApprovedDrawingsDEF.UserID := FUserID;
        frmApprovedDrawingsDEF.ShowModal;
      finally
        frmApprovedDrawingsDEF.Release;
        Close;
      end;
    end
    else
    {$endregion}

    {$region 'Merchandising Drawings'}
    if FCategory = 'MerchandisingDrawingsVersionStatus' then
    begin
      frmMerchandisingDrawingsDEF := TfrmMerchandisingDrawingsDEF.Create(Self);
      try
        frmMerchandisingDrawingsDEF.ProjectID := FProjectID;
        frmMerchandisingDrawingsDEF.MerchandisingDrawingsID := 0;
        frmMerchandisingDrawingsDEF.UserID := FUserID;
        frmMerchandisingDrawingsDEF.ShowModal;
      finally
        frmMerchandisingDrawingsDEF.Release;
        Close;
      end;
    end
    else
    {$endregion}

    {$region 'APC Specifications'}
    if FCategory = 'APCSpecificationsVersionStatus' then
    begin
      frmAPCSpecificationsDEF := TfrmAPCSpecificationsDEF.Create(Self);
      try
        frmAPCSpecificationsDEF.ProjectID := FProjectID;
        frmAPCSpecificationsDEF.APCSpecificationsID := 0;
        frmAPCSpecificationsDEF.UserID := FUserID;
        frmAPCSpecificationsDEF.ShowModal;
      finally
        frmAPCSpecificationsDEF.Release;
        Close;
      end;
    end
    else
    {$endregion}

    {$region 'Buyer Options Program'}
    if FCategory = 'BuyerOptionsVersionStatus' then
    begin
      frmBuyerOptionsProgramDEF := TfrmBuyerOptionsProgramDEF.Create(Self);
      try
        frmBuyerOptionsProgramDEF.ProjectID := FProjectID;
        frmBuyerOptionsProgramDEF.BuyerOptionsProgramID := 0;
        frmBuyerOptionsProgramDEF.UserID := FUserID;
        frmBuyerOptionsProgramDEF.ShowModal;
      finally
        frmBuyerOptionsProgramDEF.Release;
        Close;
      end;
    end
    else
    {$endregion}

    {$region 'Master Cabinet File'}
    if FCategory = 'MasterCabinetFileVersionStatus' then
    begin
      frmMasterCabinetFileDEF := TfrmMasterCabinetFileDEF.Create(Self);
      try
        frmMasterCabinetFileDEF.ProjectID := FProjectID;
        frmMasterCabinetFileDEF.MasterCabinetFileID := 0;
        frmMasterCabinetFileDEF.UserID := FUserID;
        frmMasterCabinetFileDEF.ShowModal;
      finally
        frmMasterCabinetFileDEF.Release;
        Close;
      end;
    end
    else
    {$endregion}

    {$region 'Master Contract'}
    if FCategory = 'MasterContractVersionStatus' then
    begin
      frmMasterContractDEF := TfrmMasterContractDEF.Create(Self);
      try
        frmMasterContractDEF.ProjectID := FProjectID;
        frmMasterContractDEF.MasterContractID := 0;
        frmMasterContractDEF.UserID := FUserID;
        frmMasterContractDEF.ShowModal;
      finally
        frmMasterContractDEF.Release;
        Close;
      end;
    end
    else
    {$endregion}

    {$region 'Field Measure Books'}
    if FCategory = 'FieldMeasureBooksVersionStatus' then
    begin
      frmFieldMeasureBooksDEF := TfrmFieldMeasureBooksDEF.Create(Self);
      try
        frmFieldMeasureBooksDEF.ProjectID := FProjectID;
        frmFieldMeasureBooksDEF.FieldMeasureBooksID := 0;
        frmFieldMeasureBooksDEF.UserID := FUserID;
        frmFieldMeasureBooksDEF.ShowModal;
      finally
        frmFieldMeasureBooksDEF.Release;
        Close;
      end;
    end
    {$endregion}
end;

procedure TfrmReassign.acSaveExecute(Sender: TObject);
begin
  if datShareHolders.State in dsEditModes then datShareHolders.Post;
end;

procedure TfrmReassign.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datShareHolders.State in dsEditModes;
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmReassign.datShareHoldersBeforePost(DataSet: TDataSet);
begin
  if FCategory = 'ContractAddendumVersionStatus' then
    DataSet.FieldByName('ContractAddendumID').AsInteger := qryVersions.FieldByName('ID').AsInteger
  else
  if FCategory = 'OptionsPricingVersionStatus' then
    DataSet.FieldByName('OptionsPricingID').AsInteger := qryVersions.FieldByName('ID').AsInteger
  else
  if FCategory = 'ApprovedDrawingsVersionStatus' then
    DataSet.FieldByName('ApprovedDrawingsID').AsInteger := qryVersions.FieldByName('ID').AsInteger
  else
  if FCategory = 'MerchandisingDrawingsVersionStatus' then
    DataSet.FieldByName('MerchandisingDrawingsID').AsInteger := qryVersions.FieldByName('ID').AsInteger
  else
  if FCategory = 'APCSpecificationsVersionStatus' then
    DataSet.FieldByName('APCSpecificationsID').AsInteger := qryVersions.FieldByName('ID').AsInteger
  else
  if FCategory = 'BuyerOptionsVersionStatus' then
    DataSet.FieldByName('BuyerOptionsProgramID').AsInteger := qryVersions.FieldByName('ID').AsInteger
  else
  if FCategory = 'MasterCabinetFileVersionStatus' then
    DataSet.FieldByName('MasterCabinetFileID').AsInteger := qryVersions.FieldByName('ID').AsInteger
  else
  if FCategory = 'MasterContractVersionStatus' then
    DataSet.FieldByName('MasterContractID').AsInteger := qryVersions.FieldByName('ID').AsInteger
  else
  if FCategory = 'FieldMeasureBooksVersionStatus' then
    DataSet.FieldByName('FieldMeasureBooksID').AsInteger := qryVersions.FieldByName('ID').AsInteger;
end;

procedure TfrmReassign.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datShareHolders.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datShareHolders.Post
    else
      datShareHolders.Cancel;
  end;
end;

procedure TfrmReassign.FormShow(Sender: TObject);
begin
  qryProject.Close;
  qryProject.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryProject.Open;

  if FCategory = 'ContractAddendumVersionStatus' then
  begin
    edtCategory.Text := 'Base House Contract';
    cbVersions.DataBinding.DataField := 'ContractAddendum';
    cbVersions.Properties.KeyFieldNames := 'Addendum';
    cbVersions.Properties.ListFieldNames := 'Addendum';

    qryVersions.Close;
    qryVersions.CommandText :=
      'SELECT ID, Addendum FROM ProjectContractAddendum WHERE ProjectID = ' + IntToStr(FProjectID);
    qryVersions.Open;
  end
  else
  if FCategory = 'OptionsPricingVersionStatus' then
  begin
    edtCategory.Text := 'Options Pricing';
    cbVersions.DataBinding.DataField := 'OptionsPricing';
    cbVersions.Properties.KeyFieldNames := 'Version';
    cbVersions.Properties.ListFieldNames := 'Version';

    qryVersions.Close;
    qryVersions.CommandText :=
      'SELECT ID, [Version] FROM ProjectOptionsPricingProgram WHERE ProjectID = ' + IntToStr(FProjectID);
    qryVersions.Open;
  end
  else
  if FCategory = 'ApprovedDrawingsVersionStatus' then
  begin
    edtCategory.Text := 'Base House Drawings';
    cbVersions.DataBinding.DataField := 'ApprovedDrawings';
    cbVersions.Properties.KeyFieldNames := 'Version';
    cbVersions.Properties.ListFieldNames := 'Version';

    qryVersions.Close;
    qryVersions.CommandText :=
      'SELECT ID, [Version] FROM ProjectApprovedDrawings WHERE ProjectID = ' + IntToStr(FProjectID);
    qryVersions.Open;
  end
  else
  if FCategory = 'MerchandisingDrawingsVersionStatus' then
  begin
    edtCategory.Text := 'Merchandising Drawings';
    cbVersions.DataBinding.DataField := 'MerchandisingDrawings';
    cbVersions.Properties.KeyFieldNames := 'Version';
    cbVersions.Properties.ListFieldNames := 'Version';

    qryVersions.Close;
    qryVersions.CommandText :=
      'SELECT ID, [Version] FROM ProjectMerchandisingDrawings WHERE ProjectID = ' + IntToStr(FProjectID);
    qryVersions.Open;
  end
  else
  if FCategory = 'APCSpecificationsVersionStatus' then
  begin
    edtCategory.Text := 'APC Specifications';
    cbVersions.DataBinding.DataField := 'APCSpecifications';
    cbVersions.Properties.KeyFieldNames := 'Revision';
    cbVersions.Properties.ListFieldNames := 'Revision';

    qryVersions.Close;
    qryVersions.CommandText :=
      'SELECT ID, [Revision] FROM ProjectAPCSpecifications WHERE ProjectID = ' + IntToStr(FProjectID);
    qryVersions.Open;
  end
  else
  if FCategory = 'BuyerOptionsVersionStatus' then
  begin
    edtCategory.Text := 'Buyer Options';
    cbVersions.DataBinding.DataField := 'BuyerOptionsProgram';
    cbVersions.Properties.KeyFieldNames := 'Revision';
    cbVersions.Properties.ListFieldNames := 'Revision';

    qryVersions.Close;
    qryVersions.CommandText :=
      'SELECT ID, [Revision] FROM ProjectBuyerOptionsProgram WHERE ProjectID = ' + IntToStr(FProjectID);
    qryVersions.Open;
  end
  else
  if FCategory = 'MasterCabinetFileVersionStatus' then
  begin
    edtCategory.Text := 'Master Cabinet Files';
    cbVersions.DataBinding.DataField := 'MasterCabinetFile';
    cbVersions.Properties.KeyFieldNames := 'Version';
    cbVersions.Properties.ListFieldNames := 'Version';

    qryVersions.Close;
    qryVersions.CommandText :=
      'SELECT ID, [Version] FROM ProjectMasterCabinetFile WHERE ProjectID = ' + IntToStr(FProjectID);
    qryVersions.Open;
  end
  else
  if FCategory = 'MasterContractVersionStatus' then
  begin
    edtCategory.Text := 'Master Contract';
    cbVersions.DataBinding.DataField := 'MasterContract';
    cbVersions.Properties.KeyFieldNames := 'Revision';
    cbVersions.Properties.ListFieldNames := 'Revision';

    qryVersions.Close;
    qryVersions.CommandText :=
      'SELECT ID, [Revision] FROM ProjectMasterContract WHERE ProjectID = ' + IntToStr(FProjectID);
    qryVersions.Open;
  end
  else
  if FCategory = 'FieldMeasureBooksVersionStatus' then
  begin
    edtCategory.Text := 'Field Measure Books';
    cbVersions.DataBinding.DataField := 'FieldMeasureBooks';
    cbVersions.Properties.KeyFieldNames := 'Revision';
    cbVersions.Properties.ListFieldNames := 'Revision';

    qryVersions.Close;
    qryVersions.CommandText :=
      'SELECT ID, [Revision] FROM ProjectFieldMeasureBooks WHERE ProjectID = ' + IntToStr(FProjectID);
    qryVersions.Open;
  end;

  datShareHolders.Close;
  datShareHolders.Parameters.ParamByName('ProjectID').Value := FProjectID;
  datShareHolders.Parameters.ParamByName('PCOID').Value := FPCOID;
  datShareHolders.Open;

end;

end.
