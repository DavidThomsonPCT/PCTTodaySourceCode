unit ufrmComputerImage;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxDBLookupComboBox,
  cxBlobEdit, cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, cxClasses, System.ImageList, Vcl.ImgList, cxImageList,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes;

type
  TfrmComputerImage = class(TForm)
    datImages: TFDQuery;
    dsImages: TDataSource;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    cxImageList: TcxImageList;
    cxStyleRepository1: TcxStyleRepository;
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
    GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet;
    grdStatic: TcxGrid;
    tvImages: TcxGridDBTableView;
    tvImagesID: TcxGridDBColumn;
    tvImagesModel: TcxGridDBColumn;
    tvImagesDescription: TcxGridDBColumn;
    tvImagesCreatedBy: TcxGridDBColumn;
    tvImagesCreatedDate: TcxGridDBColumn;
    lvImages: TcxGridLevel;
    ActionToolBar1: TActionToolBar;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FModel: String;
    procedure SetModel(const Value: String);
    procedure SaveImages;
    procedure CancelImages;
    { Private declarations }
  public
    { Public declarations }
    property Model: String read FModel write SetModel;
  end;

var
  frmComputerImage: TfrmComputerImage;

implementation

{$R *.dfm}

uses udmAssets;

{ TfrmComputerImages }

procedure TfrmComputerImage.acCancelExecute(Sender: TObject);
begin
  CancelImages;
end;

procedure TfrmComputerImage.acNewExecute(Sender: TObject);
begin
  SaveImages;
  datImages.Insert;
end;

procedure TfrmComputerImage.acSaveExecute(Sender: TObject);
begin
  SaveImages;
end;

procedure TfrmComputerImage.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datImages.Active and
      ((datImages.State in [dsEdit, dsinsert]) or (datImages.ChangeCount > 0)));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmComputerImage.CancelImages;
begin
  if datImages.ChangeCount > 0 then datImages.CancelUpdates;
end;

procedure TfrmComputerImage.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datImages.State in [dsEdit, dsInsert] then datImages.Post;
  if (datImages.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveImages;
    end
    else
    begin
      CancelImages;
    end;
  end;
end;

procedure TfrmComputerImage.FormShow(Sender: TObject);
begin
  datImages.Close;
  datImages.ParamByName('Model').AsString := FModel;
  datImages.Open();
end;

procedure TfrmComputerImage.SaveImages;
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

procedure TfrmComputerImage.SetModel(const Value: String);
begin
  FModel := Value;
end;

end.
