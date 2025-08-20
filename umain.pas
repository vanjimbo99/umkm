unit umain;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Layouts,
  FMX.Objects, FMX.TabControl, System.Skia, FMX.Skia, FMX.Controls.Presentation,
  FMX.StdCtrls, FMX.Edit, FMX.wwEdit,IdGlobal,IdHashMessageDigest,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  system.IOUtils,System.IniFiles,REST.Response.Adapter,system.JSON,Request,
  FMX.wwDataGrid, FMX.wwLayouts, FMX.wwBaseGrid, FMX.wwColumnTypes,
  Data.Bind.Components, Data.Bind.DBScope, FMX.DateTimeCtrls;

type
  Tfmain = class(TForm)
    Layout1: TLayout;
    Layout2: TLayout;
    Rectangle1: TRectangle;
    TabControl1: TTabControl;
    TabItem1: TTabItem;
    TabItem2: TTabItem;
    Layout3: TLayout;
    Layout4: TLayout;
    SkLabel1: TSkLabel;
    StyleBook1: TStyleBook;
    Layout14: TLayout;
    GridPanelLayout11: TGridPanelLayout;
    CornerButton19: TCornerButton;
    CornerButton20: TCornerButton;
    txtlogin_clid: TwwEdit;
    txtlogin_scid: TwwEdit;
    TabItem3: TTabItem;
    Layout5: TLayout;
    Layout6: TLayout;
    SkLabel2: TSkLabel;
    Layout7: TLayout;
    GridPanelLayout1: TGridPanelLayout;
    CornerButton1: TCornerButton;
    CornerButton2: TCornerButton;
    txtreg_umkm: TwwEdit;
    txtreg_alamat: TwwEdit;
    txtreg_nohp: TwwEdit;
    txtreg_clid: TwwEdit;
    txtreg_scid: TwwEdit;
    CornerButton3: TCornerButton;
    TabItem4: TTabItem;
    Layout8: TLayout;
    Layout9: TLayout;
    TabControl2: TTabControl;
    TabItem5: TTabItem;
    TabItem6: TTabItem;
    GridPanelLayout5: TGridPanelLayout;
    btnmenu1: TCornerButton;
    Layout48: TLayout;
    SkSvg4: TSkSvg;
    SkLabel8: TSkLabel;
    CornerButton5: TCornerButton;
    CornerButton6: TCornerButton;
    btnmenu4: TCornerButton;
    Layout11: TLayout;
    SkLabel5: TSkLabel;
    TabItem7: TTabItem;
    Layout12: TLayout;
    SkLabel6: TSkLabel;
    TabItem8: TTabItem;
    Layout13: TLayout;
    SkLabel7: TSkLabel;
    TabItem9: TTabItem;
    Layout15: TLayout;
    SkLabel9: TSkLabel;
    Layout17: TLayout;
    SkSvg2: TSkSvg;
    SkLabel11: TSkLabel;
    Layout18: TLayout;
    SkSvg3: TSkSvg;
    SkLabel12: TSkLabel;
    Layout16: TLayout;
    SkSvg1: TSkSvg;
    SkLabel10: TSkLabel;
    adoumkm: TFDMemTable;
    SkSvg5: TSkSvg;
    msginfo: TLayout;
    Rectangle2: TRectangle;
    Rectangle3: TRectangle;
    Layout31: TLayout;
    Layout32: TLayout;
    SkSvg6: TSkSvg;
    Layout33: TLayout;
    lblinfo: TSkLabel;
    Layout34: TLayout;
    CornerButton9: TCornerButton;
    adoumkmkode: TIntegerField;
    adoumkmumkm: TStringField;
    adoumkmalamat: TStringField;
    adoumkmnohp: TStringField;
    adoumkmclid: TStringField;
    adoumkmscid: TStringField;
    adoumkmdatauser: TStringField;
    Layout21: TLayout;
    GridPanelLayout2: TGridPanelLayout;
    CornerButton7: TCornerButton;
    CornerButton8: TCornerButton;
    CornerButton10: TCornerButton;
    wwDataGrid1: TwwDataGrid;
    adomakanan: TFDMemTable;
    adomakanankode: TIntegerField;
    adomakanankodeumkm: TIntegerField;
    adomakananbarang: TStringField;
    adomakananharga: TFloatField;
    dsmakanan: TBindSourceDB;
    wwDataGrid1barang: TwwGridColumn;
    wwDataGrid1harga: TwwGridColumn;
    Layout20: TLayout;
    GridPanelLayout4: TGridPanelLayout;
    CornerButton13: TCornerButton;
    CornerButton14: TCornerButton;
    CornerButton15: TCornerButton;
    Layout22: TLayout;
    wwDataGrid2: TwwDataGrid;
    Layout23: TLayout;
    Layout24: TLayout;
    wwDataGrid3: TwwDataGrid;
    Layout25: TLayout;
    GridPanelLayout7: TGridPanelLayout;
    CornerButton21: TCornerButton;
    CornerButton22: TCornerButton;
    Layout26: TLayout;
    Layout27: TLayout;
    SkLabel20: TSkLabel;
    SkLabel21: TSkLabel;
    GridPanelLayout6: TGridPanelLayout;
    CornerButton16: TCornerButton;
    CornerButton17: TCornerButton;
    GridPanelLayout8: TGridPanelLayout;
    DateEdit1: TDateEdit;
    SkLabel22: TSkLabel;
    DateEdit2: TDateEdit;
    adolaporan: TFDMemTable;
    dslaporan: TBindSourceDB;
    adolaporankode: TIntegerField;
    adolaporantgl: TDateField;
    adolaporanjam: TStringField;
    adolaporanbarang: TStringField;
    adolaporannota: TStringField;
    adolaporanqty: TIntegerField;
    adolaporanharga: TFloatField;
    adolaporantotal: TFloatField;
    wwDataGrid3tgl: TwwGridColumn;
    wwDataGrid3jam: TwwGridColumn;
    wwDataGrid3barang: TwwGridColumn;
    wwDataGrid3qty: TwwGridColumn;
    wwDataGrid3harga: TwwGridColumn;
    wwDataGrid3total: TwwGridColumn;
    Layout10: TLayout;
    lblumkm: TSkLabel;
    lblalamat: TSkLabel;
    adogeneratenota: TFDMemTable;
    adogeneratenotake: TIntegerField;
    txtnota: TSkLabel;
    adocarimakanan: TFDMemTable;
    dscarimakanan: TBindSourceDB;
    adocarimakanankode: TIntegerField;
    adocarimakanankodeumkm: TIntegerField;
    adocarimakananbarang: TStringField;
    adocarimakananharga: TFloatField;
    adocek: TFDMemTable;
    adocekkode: TIntegerField;
    adovtransaksi: TFDMemTable;
    dsvtransaksi: TBindSourceDB;
    adovtransaksikodedtransaksi: TIntegerField;
    adovtransaksibarang: TStringField;
    adovtransaksiqty: TIntegerField;
    adovtransaksiharga: TFloatField;
    adovtransaksitotal: TFloatField;
    wwDataGrid2barang: TwwGridColumn;
    wwDataGrid2qty: TwwGridColumn;
    wwDataGrid2total: TwwGridColumn;
    msglogout: TLayout;
    Rectangle10: TRectangle;
    Rectangle11: TRectangle;
    Layout36: TLayout;
    Layout37: TLayout;
    SkSvg7: TSkSvg;
    Layout38: TLayout;
    SkLabel4: TSkLabel;
    Layout39: TLayout;
    GridPanelLayout10: TGridPanelLayout;
    CornerButton26: TCornerButton;
    CornerButton27: TCornerButton;
    Layout46: TLayout;
    Layout47: TLayout;
    SkLabel13: TSkLabel;
    SkLabel26: TSkLabel;
    Layout49: TLayout;
    GridPanelLayout13: TGridPanelLayout;
    CornerButton23: TCornerButton;
    CornerButton30: TCornerButton;
    CornerButton4: TCornerButton;
    adototal: TFDMemTable;
    adototalkodeumkm: TIntegerField;
    adototaltotal: TFloatField;
    adototaljual: TFDMemTable;
    adototaljualkodeumkm: TIntegerField;
    adototaljualnota: TStringField;
    adototaljualtotal: TFloatField;
    forminputtransaksi: TLayout;
    Rectangle4: TRectangle;
    Rectangle5: TRectangle;
    Layout29: TLayout;
    Layout30: TLayout;
    GridPanelLayout9: TGridPanelLayout;
    CornerButton18: TCornerButton;
    CornerButton24: TCornerButton;
    Layout28: TLayout;
    txtcarimakanan: TwwEdit;
    CornerButton25: TCornerButton;
    wwDataGrid4: TwwDataGrid;
    wwDataGrid4barang: TwwGridColumn;
    wwDataGrid4harga: TwwGridColumn;
    Layout35: TLayout;
    Rectangle6: TRectangle;
    SkLabel25: TSkLabel;
    msghapus: TLayout;
    Rectangle12: TRectangle;
    Rectangle13: TRectangle;
    Layout41: TLayout;
    Layout42: TLayout;
    SkSvg8: TSkSvg;
    Layout43: TLayout;
    SkLabel23: TSkLabel;
    Layout45: TLayout;
    GridPanelLayout12: TGridPanelLayout;
    CornerButton28: TCornerButton;
    CornerButton29: TCornerButton;
    forminputmakanan: TLayout;
    Rectangle7: TRectangle;
    Rectangle8: TRectangle;
    Layout40: TLayout;
    Layout44: TLayout;
    GridPanelLayout3: TGridPanelLayout;
    CornerButton11: TCornerButton;
    CornerButton12: TCornerButton;
    Layout50: TLayout;
    Layout51: TLayout;
    Rectangle9: TRectangle;
    SkLabel3: TSkLabel;
    txtmakanan: TwwEdit;
    SkLabel18: TSkLabel;
    Harga: TSkLabel;
    txtharga: TwwEdit;
    Layout19: TLayout;
    Layout52: TLayout;
    Layout53: TLayout;
    Layout54: TLayout;
    SkLabel14: TSkLabel;
    txtadmin_umkm: TwwEdit;
    Layout55: TLayout;
    Layout56: TLayout;
    SkLabel15: TSkLabel;
    txtadmin_alamat: TwwEdit;
    Layout57: TLayout;
    Layout58: TLayout;
    SkLabel16: TSkLabel;
    txtadmin_nohp: TwwEdit;
    Layout59: TLayout;
    Layout60: TLayout;
    SkLabel17: TSkLabel;
    txtadmin_clid: TwwEdit;
    SkLabel19: TSkLabel;
    txtadmin_scid: TwwEdit;
    procedure btnmenu1Click(Sender: TObject);
    procedure CornerButton3Click(Sender: TObject);
    procedure CornerButton20Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CornerButton2Click(Sender: TObject);
    procedure CornerButton19Click(Sender: TObject);
    procedure CornerButton9Click(Sender: TObject);
    procedure CornerButton1Click(Sender: TObject);
    procedure CornerButton10Click(Sender: TObject);
    procedure CornerButton12Click(Sender: TObject);
    procedure CornerButton11Click(Sender: TObject);
    procedure CornerButton7Click(Sender: TObject);
    procedure CornerButton22Click(Sender: TObject);
    procedure btnmenu4Click(Sender: TObject);
    procedure txthargaChangeTracking(Sender: TObject);
    procedure CornerButton5Click(Sender: TObject);
    procedure CornerButton15Click(Sender: TObject);
    procedure CornerButton6Click(Sender: TObject);
    procedure CornerButton17Click(Sender: TObject);
    procedure CornerButton16Click(Sender: TObject);
    procedure CornerButton24Click(Sender: TObject);
    procedure CornerButton13Click(Sender: TObject);
    procedure CornerButton25Click(Sender: TObject);
    procedure CornerButton18Click(Sender: TObject);
    procedure CornerButton23Click(Sender: TObject);
    procedure CornerButton4Click(Sender: TObject);
    procedure CornerButton27Click(Sender: TObject);
    procedure CornerButton26Click(Sender: TObject);
    procedure CornerButton29Click(Sender: TObject);
    procedure CornerButton14Click(Sender: TObject);
    procedure adovtransaksiBeforePost(DataSet: TDataSet);
    procedure CornerButton30Click(Sender: TObject);
    procedure CornerButton28Click(Sender: TObject);
  private
    { Private declarations }
    ke:integer;
    paths,datauser:string;
    fileini:TIniFile;
    procedure JsonToDataset(aDataset: TDataSet; aJSON: string; anode: string);
    procedure OpenQuery(fdm:TFDMemTable;urlapi:string;anode:string;token:string);
    procedure ExecQuery(urlapi:string;token:string);
  public
    { Public declarations }
  end;

var
  fmain: Tfmain;

implementation

{$R *.fmx}
uses
  RICK.Loading.Interfaces,
  RICK.Loading;

function MD5(const fileName : string) : string;
var
    hashMessageDigest5 : TIdHashMessageDigest5;
begin
    hashMessageDigest5 := nil;
    try
        hashMessageDigest5 := TIdHashMessageDigest5.Create;
        Result := IdGlobal.IndyLowerCase ( hashMessageDigest5.HashStringAsHex ( fileName ) );
    finally
        hashMessageDigest5.Free;
    end;
 end;

procedure ribuan(edit : TwwEdit);
var
  sRupiah: string;
  iRupiah: Currency;
begin
  //ribuan --> currency ( menyesuaikan setting windows )
  sRupiah := edit.Text;
  sRupiah := StringReplace(sRupiah,',','',[rfReplaceAll,rfIgnoreCase]); // hilangkan char koma , pemisah //ribuan selain IDR
  sRupiah := StringReplace(sRupiah,'.','',[rfReplaceAll,rfIgnoreCase]); //remove char titik .    pemisah //ribuan IDR
  iRupiah := StrToCurrDef(sRupiah,0); // convert srupiah ke currency

  //currency --> format ribuan
  edit.Text := FormatCurr('#,###',iRupiah);
  edit.SelStart := length(edit.text);
end;

function hapusribuan(edit : TwwEdit): string;
var hasil : string;
begin
  hasil := edit.text;
  hasil := StringReplace(hasil,',','',[rfReplaceAll,rfIgnoreCase]);
  hasil := StringReplace(hasil,'.','',[rfReplaceAll,rfIgnoreCase]);
  hapusribuan := hasil;
end;

procedure Tfmain.JsonToDataset(aDataset: TDataSet; aJSON: string; anode: string);
var
  JSValue: TJSonValue;
  JSArray: TJSONArray;
  vConv : TCustomJSONDataSetAdapter;
begin
   if (aJSON = EmptyStr) then
  begin
    Exit;
  end;
  JSValue := TJSonObject.ParseJSONValue(aJSON);
  JSArray := JSValue.GetValue<TJSONArray>(anode);
  vConv := TCustomJSONDataSetAdapter.Create(Nil);
  try
    vConv.Dataset := aDataset;
    vConv.UpdateDataSet(JSArray);
  finally
    vConv.Free;
    JSArray.Free;
  end;
end;

procedure Tfmain.OpenQuery(fdm:TFDMemTable;urlapi:string;anode:string;token:string);
var
  Request: TRequest;
  str:string;
begin
  Request := TRequest.Create;
  str := Request.GET(urlapi,token);
  JsonToDataset(fdm,str,anode);
end;

procedure Tfmain.txthargaChangeTracking(Sender: TObject);
begin
   ribuan(txtharga);
end;

procedure Tfmain.ExecQuery(urlapi:string;token:string);
var
  Request: TRequest;
  str:string;
begin
  Request := TRequest.Create;
  str := Request.DELETE(urlapi,token);

end;

procedure Tfmain.adovtransaksiBeforePost(DataSet: TDataSet);
{var
  parameterEdit: TStringStream;
  Request: TRequest;
  str: string; }
begin
  {ShowMessage(IntToStr(wwDataGrid2qty.Field.AsInteger));
  Request := TRequest.Create;
  parameterEdit := TStringStream.Create('qty='+ IntToStr(wwDataGrid2qty.Field.AsInteger)
                                              ,TEncoding.UTF8);
  str := Request.PUT('rest/dtransaksi/update/' +
        IntToStr(adovtransaksikodedtransaksi.Value), parameterEdit,'');

  wwDataGrid2.BeginUpdate;
  OpenQuery(adovtransaksi,'rest/vtransaksi/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');
  wwDataGrid2.EndUpdate;  }
end;

procedure Tfmain.btnmenu1Click(Sender: TObject);
begin
    TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin
        wwDataGrid1.BeginUpdate;
        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);
        adomakanan.DisableControls;
        try
        OpenQuery(adomakanan,'rest/makanan/'+IntToStr(adoumkmkode.Value),'Response','');
        finally
          adomakanan.EnableControls;
        end;
        wwDataGrid1.RefreshGrid(True);
        wwDataGrid1.EndUpdate;

        TabControl2.ActiveTab:=TabItem6;
    end);
end;

procedure Tfmain.btnmenu4Click(Sender: TObject);
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);
        txtadmin_umkm.Text:=adoumkmumkm.Value;
        txtadmin_alamat.Text:=adoumkmalamat.Value;
        txtadmin_nohp.Text:=adoumkmnohp.Value;
        txtadmin_clid.Text:=adoumkmclid.Value;
        txtadmin_scid.Text:=adoumkmscid.Value;
        TabControl2.ActiveTab:=TabItem9;

    end);
end;

procedure Tfmain.CornerButton10Click(Sender: TObject);
begin
   TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);

        TabControl2.ActiveTab:=TabItem5;
    end);
end;

procedure Tfmain.CornerButton11Click(Sender: TObject);
var
   Request : TRequest;
   parameterAdd: TStringList;
   str:string;
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);

        if Length(Trim(txtmakanan.Text))=0 then begin

        end else if Length(Trim(txtharga.Text))=0 then begin

        end else begin
            wwDataGrid1.BeginUpdate;

            Request := TRequest.Create;
            parameterAdd := TStringList.Create;
            parameterAdd.Add('kodeumkm=' +IntToStr(adoumkmkode.Value));
            parameterAdd.Add('barang=' +txtmakanan.Text);
            parameterAdd.Add('harga=' +floattostr(strtofloat(hapusribuan(txtharga))));
            

            str := Request.POST('rest/makanan/tambah', parameterAdd,'');

            adomakanan.DisableControls;
            try
            OpenQuery(adomakanan,'rest/makanan/'+IntToStr(adoumkmkode.Value),'Response','');
            finally
              adomakanan.EnableControls;
            end;

            wwDataGrid1.RefreshGrid(True);
            wwDataGrid1.EndUpdate;

            forminputmakanan.Visible:=False;
        end;



    end);
end;

procedure Tfmain.CornerButton12Click(Sender: TObject);
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);

        forminputmakanan.Visible:=False;

    end);
end;

procedure Tfmain.CornerButton13Click(Sender: TObject);
begin
 TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);
        adocarimakanan.DisableControls;
        try
          if Length(Trim(txtcarimakanan.Text))=0 then begin
            OpenQuery(adocarimakanan,'rest/makanan/'+IntToStr(adoumkmkode.Value),'Response','');
          end else begin
            OpenQuery(adocarimakanan,'rest/makanan/'+IntToStr(adoumkmkode.Value)+'/'+txtcarimakanan.Text,'Response','');
          end;
        finally
          adocarimakanan.EnableControls;
        end;

        forminputtransaksi.Visible:=true;
    end);
end;

procedure Tfmain.CornerButton14Click(Sender: TObject);
begin
   TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);

        if adovtransaksi.RecordCount>0 then begin
          msghapus.Visible:=true;
        end;



    end);
end;

procedure Tfmain.CornerButton15Click(Sender: TObject);
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);


        TabControl2.ActiveTab:=TabItem5;
    end);
end;

procedure Tfmain.CornerButton16Click(Sender: TObject);
begin
     TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin
        wwDataGrid3.BeginUpdate;
        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);

        adolaporan.DisableControls;
        try
        OpenQuery(adolaporan,'rest/laporanpenjualan/'+IntToStr(adoumkmkode.Value)+'/'+FormatDateTime('yyyy-mm-dd',DateEdit1.Date)+'/'+FormatDateTime('yyyy-mm-dd',DateEdit2.Date),'Response','');
        OpenQuery(adototal,'rest/totaltransaksi/'+IntToStr(adoumkmkode.Value)+'/'+FormatDateTime('yyyy-mm-dd',DateEdit1.Date)+'/'+FormatDateTime('yyyy-mm-dd',DateEdit2.Date),'Response','');
        wwDataGrid3.ColumnByName('total').Footer.text:=FloatToStrF(adototaltotal.Value, ffCurrency, 10, 2);
        finally
          adolaporan.EnableControls;
        end;
        wwDataGrid3.RefreshGrid(True);
        wwDataGrid3.EndUpdate;
    end);
end;

procedure Tfmain.CornerButton17Click(Sender: TObject);
begin
    TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);

        TabControl2.ActiveTab:=TabItem5;

    end);
end;

procedure Tfmain.CornerButton18Click(Sender: TObject);
var
   Request : TRequest;
   parameterAdd: TStringList;
   str:string;
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);
         wwDataGrid2.BeginUpdate;
         OpenQuery(adocek,'rest/ceknota/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');
         if adocek.RecordCount=0 then begin

            Request := TRequest.Create;
            parameterAdd := TStringList.Create;
            parameterAdd.Add('kodeumkm=' +IntToStr(adoumkmkode.Value));
            parameterAdd.Add('tgl=' +FormatDateTime('yyyy-mm-dd',Now));
            parameterAdd.Add('jam=' +FormatDateTime('hh:mm:ss',Now));
            parameterAdd.Add('ke=' +IntToStr(ke));
            parameterAdd.Add('nota=' +txtnota.Text);

            str := Request.POST('rest/mtransaksi/tambah', parameterAdd,'');

            OpenQuery(adocek,'rest/ceknota/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');

            Request := TRequest.Create;
            parameterAdd := TStringList.Create;
            parameterAdd.Add('kodemtransaksi=' +IntToStr(adocekkode.Value));
            parameterAdd.Add('kodebarang=' +IntToStr(adocarimakanankode.Value));
            parameterAdd.Add('qty=' +IntToStr(1));
            parameterAdd.Add('harga=' +FloatToStr(adocarimakananharga.Value));

            str := Request.POST('rest/dtransaksi/tambah', parameterAdd,'');

          end else begin
            Request := TRequest.Create;
            parameterAdd := TStringList.Create;
            parameterAdd.Add('kodemtransaksi=' +IntToStr(adocekkode.Value));
            parameterAdd.Add('kodebarang=' +IntToStr(adocarimakanankode.Value));
            parameterAdd.Add('qty=' +IntToStr(1));
            parameterAdd.Add('harga=' +FloatToStr(adocarimakananharga.Value));

            str := Request.POST('rest/dtransaksi/tambah', parameterAdd,'');

          end;
          adovtransaksi.DisableControls;
          try
            OpenQuery(adovtransaksi,'rest/vtransaksi/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');
            OpenQuery(adototaljual,'rest/totaljual/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');
            wwDataGrid2.ColumnByName('total').Footer.text:=FloatToStrF(adototaljualtotal.Value, ffCurrency, 10, 2);
          finally
            adovtransaksi.EnableControls;
          end;

          wwDataGrid2.RefreshGrid(True);
          wwDataGrid2.EndUpdate;
    end);
end;

procedure Tfmain.CornerButton19Click(Sender: TObject);
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);

        if Length(Trim(txtlogin_clid.Text))=0 then begin
            TThread.Synchronize(TThread.Current,
            procedure
            begin
               lblinfo.Text:='Isikan Client ID Anda';
               msginfo.Visible:=true;
            end);
        end else if Length(Trim(txtlogin_scid.Text))=0 then begin
           TThread.Synchronize(TThread.Current,
            procedure
            begin
               lblinfo.Text:='Isikan Secret ID Anda';
               msginfo.Visible:=true;
            end);
        end else begin
            datauser:=txtlogin_clid.Text+txtlogin_scid.Text;

           

            OpenQuery(adoumkm,'rest/auth/'+datauser,'Response','');



            if adoumkm.RecordCount=0 then begin
               TabControl1.ActiveTab:=TabItem2;
               TabControl2.ActiveTab:=TabItem5;
            end else begin
               fileini:=TIniFile.Create(paths);
               try
                   fileini.WriteString('user','datauser',datauser);
               finally
                   fileini.Free;
               end;

              lblumkm.Text:=adoumkmumkm.Value;
              lblalamat.Text:=adoumkmalamat.Value;

              TabControl1.ActiveTab:=TabItem4;
              TabControl2.ActiveTab:=TabItem5;

            end;
        end;
    end);
end;

procedure Tfmain.CornerButton1Click(Sender: TObject);
var
   Request : TRequest;
   parameterAdd: TStringList;
   str:string;
begin
        if Length(Trim(txtreg_umkm.Text))=0 then begin
            TThread.Synchronize(TThread.Current,
            procedure
            begin
               lblinfo.Text:='Isikan Nama UMKM Anda!';
               msginfo.Visible:=true;
            end);
        end else if Length(Trim(txtreg_alamat.Text))=0 then begin
           TThread.Synchronize(TThread.Current,
            procedure
            begin
               lblinfo.Text:='Isikan Alamat UMKM Anda!';
               msginfo.Visible:=true;
            end);
        end else begin
            Request := TRequest.Create;
            parameterAdd := TStringList.Create;
            parameterAdd.Add('umkm=' +txtreg_umkm.Text);
            parameterAdd.Add('alamat=' +txtreg_alamat.Text);
            parameterAdd.Add('nohp=' +txtreg_nohp.Text);
            parameterAdd.Add('clid=' +txtreg_clid.Text);
            parameterAdd.Add('scid=' +txtreg_scid.Text);

            str := Request.POST('rest/umkm/tambah', parameterAdd,'');

           

            datauser:=txtreg_clid.Text+txtreg_scid.Text;
           

            OpenQuery(adoumkm,'rest/auth/'+datauser,'Response','');
            if adoumkm.RecordCount>0 then begin
               fileini:=TIniFile.Create(paths);
               try
                   fileini.WriteString('user','datauser',datauser);
               finally
                   fileini.Free;
               end;
              lblumkm.Text:=adoumkmumkm.Value;
              lblalamat.Text:=adoumkmalamat.Value;

              TabControl1.ActiveTab:=TabItem4;
              TabControl2.TabPosition:=TTabPosition.None;
              TabControl2.ActiveTab:=TabItem5;
            end;
        end;
end;

procedure Tfmain.CornerButton20Click(Sender: TObject);
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);
        CornerButton3Click(Self);
        TabControl1.ActiveTab:=TabItem3;

    end);
end;

procedure Tfmain.CornerButton22Click(Sender: TObject);
begin
   TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);

        TabControl2.ActiveTab:=TabItem5;

    end);
end;

procedure Tfmain.CornerButton23Click(Sender: TObject);
var
 i:integer;
begin

   TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin
        wwDataGrid2.BeginUpdate;

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);
        {code print}

        {end code print}

        //generate nota
        OpenQuery(adogeneratenota,'rest/generatenota/'+IntToStr(adoumkmkode.Value)+'/'+FormatDateTime('yyyy-mm-dd',Date),'Response','');
        if adogeneratenota.RecordCount>0 then begin
          ke:=adogeneratenotake.Value+1;
        end else begin
          ke:=1;
        end;

        txtnota.Text:='TR_'+FormatFloat('000#',adoumkmkode.Value)+FormatDateTime('yymmdd',Date)+FormatFloat('000#',ke);
        adovtransaksi.DisableControls;
        try
          OpenQuery(adovtransaksi,'rest/vtransaksi/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');
          wwDataGrid2.ColumnByName('total').Footer.text:=FloatToStrF(0, ffCurrency, 10, 2);
        finally
         adovtransaksi.EnableControls;
        end;
        wwDataGrid2.RefreshGrid(True);
        wwDataGrid2.EndUpdate;


    end);
end;

procedure Tfmain.CornerButton24Click(Sender: TObject);
begin
   TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);

        forminputtransaksi.Visible:=false;
    end);
end;

procedure Tfmain.CornerButton25Click(Sender: TObject);
begin
  adocarimakanan.DisableControls;
  try
    if Length(Trim(txtcarimakanan.Text))=0 then begin
      OpenQuery(adocarimakanan,'rest/makanan/'+IntToStr(adoumkmkode.Value),'Response','');
    end else begin
      OpenQuery(adocarimakanan,'rest/makanan/'+IntToStr(adoumkmkode.Value)+'/'+txtcarimakanan.Text,'Response','');
    end;
  finally

    adocarimakanan.EnableControls;
  end;
end;

procedure Tfmain.CornerButton26Click(Sender: TObject);
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);


         datauser:='';

         fileini:=TIniFile.Create(paths);
         try
           fileini.WriteString('user','datauser',datauser);
         finally
           fileini.Free;
         end;

         TabControl1.ActiveTab:=TabItem2;

    end);
end;

procedure Tfmain.CornerButton27Click(Sender: TObject);
begin
  msglogout.Visible:=False;
end;

procedure Tfmain.CornerButton28Click(Sender: TObject);
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin
        wwDataGrid2.BeginUpdate;
        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);

        ExecQuery('rest/dtransaksi/del/'+IntToStr(adovtransaksikodedtransaksi.Value),'');
        adovtransaksi.DisableControls;
        try
        OpenQuery(adovtransaksi,'rest/vtransaksi/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');
        finally
        adovtransaksi.EnableControls;
        end;
        wwDataGrid2.RefreshGrid(True);
        wwDataGrid2.EndUpdate;
        msghapus.Visible:=False;
    end);
end;

procedure Tfmain.CornerButton29Click(Sender: TObject);
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);

        msghapus.Visible:=False;

    end);
end;

procedure Tfmain.CornerButton2Click(Sender: TObject);
begin
   TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);

        TabControl1.ActiveTab:=TabItem2;

    end);
end;

procedure Tfmain.CornerButton30Click(Sender: TObject);
var
  parameterEdit: TStringStream;
  Request: TRequest;
  str: string;
begin
   TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin
        wwDataGrid2.BeginUpdate;

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);

       

        Request := TRequest.Create;
        parameterEdit := TStringStream.Create('qty='+ IntToStr(adovtransaksiqty.Value)
                                              ,TEncoding.UTF8);
        str := Request.PUT('rest/dtransaksi/update/' +
        IntToStr(adovtransaksikodedtransaksi.Value), parameterEdit,'');

        adovtransaksi.DisableControls;

        try
          OpenQuery(adovtransaksi,'rest/vtransaksi/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');
           OpenQuery(adototaljual,'rest/totaljual/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');
           wwDataGrid2.ColumnByName('total').Footer.text:=FloatToStrF(adototaljualtotal.Value, ffCurrency, 10, 2);
        finally
        adovtransaksi.EnableControls;
        end;
        wwDataGrid2.RefreshGrid(True);
        wwDataGrid2.EndUpdate;

    end);
end;

procedure Tfmain.CornerButton3Click(Sender: TObject);
begin
 Randomize;
 txtreg_clid.Text:='umkm_'+FormatFloat('0000000000#',random($7FFFFFFF));
 txtreg_scid.Text:=MD5(txtreg_clid.Text);
end;

procedure Tfmain.CornerButton4Click(Sender: TObject);
begin
  msglogout.Visible:=True;
end;

procedure Tfmain.CornerButton5Click(Sender: TObject);
begin
  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin
        wwDataGrid2.BeginUpdate;
        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);
       
        OpenQuery(adogeneratenota,'rest/generatenota/'+IntToStr(adoumkmkode.Value)+'/'+FormatDateTime('yyyy-mm-dd',Date),'Response','');
        if adogeneratenota.RecordCount>0 then begin

          ke:=adogeneratenotake.Value+1;
        end else begin
         
          ke:=1;
        end;

        txtnota.Text:='TR_'+FormatFloat('000#',adoumkmkode.Value)+FormatDateTime('yymmdd',Date)+FormatFloat('000#',ke);

        adovtransaksi.DisableControls;
        try
           OpenQuery(adovtransaksi,'rest/vtransaksi/'+IntToStr(adoumkmkode.Value)+'/'+txtnota.Text,'Response','');
           wwDataGrid2.ColumnByName('total').Footer.text:=FloatToStrF(0, ffCurrency, 10, 2);
        finally
         adovtransaksi.EnableControls;
        end;
        wwDataGrid2.RefreshGrid(true);
        wwDataGrid2.EndUpdate;

        TabControl2.ActiveTab:=TabItem7;
    end);
end;

procedure Tfmain.CornerButton6Click(Sender: TObject);
begin
   TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin
        wwDataGrid3.BeginUpdate;
        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);
        DateEdit1.Date:=Date;
        DateEdit2.Date:=Date;

        adolaporan.DisableControls;
        try
        OpenQuery(adolaporan,'rest/laporan/'+IntToStr(adoumkmkode.Value)+'/'+FormatDateTime('yyyy-mm-dd',DateEdit1.Date)+'/'+FormatDateTime('yyyy-mm-dd',DateEdit2.Date),'Response','');
        finally
          adolaporan.EnableControls;
        end;

        wwDataGrid3.EndUpdate;

        TabControl2.ActiveTab:=TabItem8;

    end);
end;

procedure Tfmain.CornerButton7Click(Sender: TObject);
begin
   TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(500);
        txtmakanan.Text:='';
        txtharga.Text:='';
        forminputmakanan.Visible:=True;

    end);
end;

procedure Tfmain.CornerButton9Click(Sender: TObject);
begin
  msginfo.Visible:=False;
end;

procedure Tfmain.FormShow(Sender: TObject);
begin

  TabControl1.TabPosition:=TTabPosition.None;
  TabControl1.ActiveTab:=TabItem2;
  TabControl2.TabPosition:=TTabPosition.None;
  TabControl2.ActiveTab:=TabItem5;

  TRICKLoading.New
    .Form(Self)
      .Execute(
      procedure
      begin

        //
        TThread.Synchronize(TThread.Current,
          procedure
          begin
            TRICKLoading.New.Form(Self)
              .ChangeMessage('Proses');
          end);
        Sleep(300);

        paths:=TPath.Combine(TPath.GetHomePath,'umkm.ini');

        if FileExists(paths) then begin
           fileini:=TIniFile.Create(paths);
           try
             datauser:=fileini.ReadString('user','datauser','');
           finally
             fileini.Free;
           end;
        end;
       

        OpenQuery(adoumkm,'rest/auth/'+datauser,'Response','');

        if adoumkm.RecordCount=0 then begin
           TabControl1.ActiveTab:=TabItem2;

        end else begin
           lblumkm.Text:=adoumkmumkm.Value;
           lblalamat.Text:=adoumkmalamat.Value;
           TabControl1.ActiveTab:=TabItem4;
        end;

    end);
end;

end.
