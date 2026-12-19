unit udmLateTasks;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmLateTasks = class(TDataModule)
    qryEngineeringTC: TFDQuery;
    qryEngineeringAverageTC: TFDQuery;
    qryMillingTC: TFDQuery;
    qryMillingAverageTC: TFDQuery;
    qryFaceFrameTC: TFDQuery;
    qryFaceFrameAverageTC: TFDQuery;
    qryNailingTC: TFDQuery;
    qryNailingAverageTC: TFDQuery;
    qrySandingTC: TFDQuery;
    qrySandingAverageTC: TFDQuery;
    qryDoorTC: TFDQuery;
    qryDoorAverageTC: TFDQuery;
    qryCustomTC: TFDQuery;
    qryCustomAverageTC: TFDQuery;
    qryFinishingTC: TFDQuery;
    qryFinishingAverageTC: TFDQuery;
    qryFinalAssemblyTC: TFDQuery;
    qryFinalAssemblyAverageTC: TFDQuery;
    qryMoldingTC: TFDQuery;
    qryMoldingAverageTC: TFDQuery;
    qryStorageTC: TFDQuery;
    qryStorageAverageTC: TFDQuery;
    qryShopTC: TFDQuery;
    qryShopAverageTC: TFDQuery;
    qryDetailsTC: TFDQuery;
    qryAverageTC: TFDQuery;
    qryDetailsTH: TFDQuery;
    qryAverageTH: TFDQuery;
    procedure DataModuleDestroy(Sender: TObject);
    procedure DataModuleCreate(Sender: TObject);
  private
    slDepartments: TStringList;
    { Private declarations }
  public
    { Public declarations }
    procedure SetUpGraphDataSets;
    procedure RefreshTaskCountData(const aStartDate, aEndDate: TDateTime);
    procedure RefreshTaskHoursData(const aStartDate, aEndDate: TDateTime);
  end;

var
  dmLateTasks: TdmLateTasks;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TdmLateTasks }

procedure TdmLateTasks.DataModuleCreate(Sender: TObject);
begin
  slDepartments := TStringList.Create;

  slDepartments.Append('Engineering');
  slDepartments.Append('Milling');
  slDepartments.Append('Face Frame');
  slDepartments.Append('Nailing');
  slDepartments.Append('Sanding');
  slDepartments.Append('Door');
  slDepartments.Append('Custom');
  slDepartments.Append('Finishing');
  slDepartments.Append('Final Assembly');
  slDepartments.Append('Molding');
  slDepartments.Append('Storage');
end;

procedure TdmLateTasks.DataModuleDestroy(Sender: TObject);
begin
  slDepartments.Free;
end;

procedure TdmLateTasks.RefreshTaskCountData(const aStartDate, aEndDate: TDateTime);
var
  i, j: integer;
begin
  j := 0;
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if (TFDQuery(components[i]).Tag = 1) or
          (TFDQuery(components[i]).Tag = 2) then
      begin
        TFDQuery(components[i]).Close;
        TFDQuery(components[i]).ParamByName('StartDate').Value := aStartDate;
        TFDQuery(components[i]).ParamByName('EndDate').Value := aEndDate;
        TFDQuery(components[i]).ParamByName('Department').Value := slDepartments.Strings[j];
        TFDQuery(components[i]).Open;
        if (TFDQuery(components[i]).Tag = 2) then Inc(j);
      end
      else
      if (TFDQuery(components[i]).Tag = 3) then
      begin
        TFDQuery(components[i]).Close;
        TFDQuery(components[i]).ParamByName('StartDate').Value := aStartDate;
        TFDQuery(components[i]).ParamByName('EndDate').Value := aEndDate;
        TFDQuery(components[i]).Open;
      end;
    end;
  end;
end;

procedure TdmLateTasks.RefreshTaskHoursData(const aStartDate,
  aEndDate: TDateTime);
var
  i, j: integer;
begin
  j := 0;
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if (TFDQuery(components[i]).Tag = 10) or
          (TFDQuery(components[i]).Tag = 20) then
      begin
        TFDQuery(components[i]).Close;
        TFDQuery(components[i]).ParamByName('StartDate').Value := aStartDate;
        TFDQuery(components[i]).ParamByName('EndDate').Value := aEndDate;
        TFDQuery(components[i]).ParamByName('Department').Value := slDepartments.Strings[j];
        TFDQuery(components[i]).Open;
        if (TFDQuery(components[i]).Tag = 20) then Inc(j);
      end
      else
      if (TFDQuery(components[i]).Tag = 30) then
      begin
        TFDQuery(components[i]).Close;
        TFDQuery(components[i]).ParamByName('StartDate').Value := aStartDate;
        TFDQuery(components[i]).ParamByName('EndDate').Value := aEndDate;
        TFDQuery(components[i]).Open;
      end;
    end;
  end;
end;

procedure TdmLateTasks.SetUpGraphDataSets;
var
  i: integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if TFDQuery(components[i]).Tag = 1 then
      begin
        TFDQuery(components[i]).SQL := qryDetailsTC.SQL;
        TFDQuery(components[i]).Params := qryDetailsTC.Params;
      end;
      if TFDQuery(components[i]).Tag = 2 then
      begin
        TFDQuery(components[i]).SQL := qryAverageTC.SQL;
        TFDQuery(components[i]).Params := qryDetailsTC.Params;
      end;
      if TFDQuery(components[i]).Tag = 10 then
      begin
        TFDQuery(components[i]).SQL := qryDetailsTH.SQL;
        TFDQuery(components[i]).Params := qryDetailsTH.Params;
      end;
      if TFDQuery(components[i]).Tag = 20 then
      begin
        TFDQuery(components[i]).SQL := qryAverageTH.SQL;
        TFDQuery(components[i]).Params := qryDetailsTH.Params;
      end;

    end;
  end;
end;

end.
