unit uFrameAnalytics;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, cxButtons, VCLTee.TeEngine, VCLTee.Series, VCLTee.TeeProcs,
  VCLTee.Chart, VCLTee.DbChart, ExtCtrls, udmLeads, JvExStdCtrls, JvButton,
  JvCtrls, ImgList, VclTee.TeeGDIPlus, Data.DB, System.ImageList;

type
  TframeAnalytics = class(TFrame)
    pnlAnalyticsBackground: TPanel;
    chartLostJobs: TDBChart;
    Series1: TLineSeries;
    chartLostRevenue: TDBChart;
    LineSeries1: TLineSeries;
    chartLostLF: TDBChart;
    LineSeries2: TLineSeries;
    imglstButtons: TImageList;
    btnBackToStart: TJvImgBtn;
    btnForwardToEnd: TJvImgBtn;
    btnForward1Page: TJvImgBtn;
    btnBack1Page: TJvImgBtn;
    procedure btnBackToStartClick(Sender: TObject);
    procedure btnBack1PageClick(Sender: TObject);
    procedure btnForwardToEndClick(Sender: TObject);
    procedure btnForward1PageClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

procedure TframeAnalytics.btnBackToStartClick(Sender: TObject);
begin
  chartLostJobs.Page:= 0;
  chartLostRevenue.Page:= 0;
  chartLostLF.Page:= 0;
end;

procedure TframeAnalytics.btnBack1PageClick(Sender: TObject);
begin

  //if chartLostJobs.Page <> 0 then
    chartLostJobs.PreviousPage;

  //if chartLostRevenue.Page <> 0 then
    chartLostRevenue.PreviousPage;

  //if chartLostLF.Page <> 0 then
    chartLostLF.PreviousPage;
end;

procedure TframeAnalytics.btnForwardToEndClick(Sender: TObject);
begin
  chartLostJobs.Page := chartLostJobs.NumPages;
  chartLostRevenue.Page:= chartLostRevenue.NumPages;
  chartLostLF.Page:= chartLostLF.NumPages;
end;

procedure TframeAnalytics.btnForward1PageClick(Sender: TObject);
begin
  chartLostJobs.NextPage;
  chartLostRevenue.NextPage;
  chartLostLF.NextPage;
end;

end.
