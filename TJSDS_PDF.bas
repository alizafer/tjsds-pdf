Attribute VB_Name = "TJSDS_Makro"
Option Explicit

' =====================================================================
'  TJSDS - Yayim PDF'i (Word'un kendi motoruyla)          surum 1.0
'  Turkish Journal of Statistics and Data Science
'
'  Etkin belgeyi, .docx ile ayni ada ve ayni klasore PDF olarak kaydeder.
'  Kullanilan ayarlar:
'    - Standart kalite (baski icin), goruntu kalitesi icin optimize
'      (OptimizeForImageQuality). Not: Word yine de gorselleri ~200 dpi'a
'      kucultur; HTML araci ozgun gorselleri ayni yere geri koyar.
'    - Basliklardan PDF yer imi, belge ozellikleri, erisilebilirlik etiketleri
'    - PDF/A KAPALI (saydamliklari duzlestirebilir)
'    - "Eksik yazi tiplerini bit eslem yap" KAPALI (metin metin kalir)
'  Dosya bilgisayardan disari gonderilmez.
'
'  Sonra: TJSDS-PDF-Araci.html sayfasina .docx ve .pdf dosyalarini birakin.
'
'  Istege bagli: araci PDF'ten sonra otomatik acmak icin asagidaki
'  ARAC_YOLU sabitine aracin web adresini ya da HTML dosyasinin tam
'  yolunu yazin, ornekler:
'  "https://ornek.github.io/tjsds-pdf/"
'  "C:\Users\editor\Documents\TJSDS\TJSDS-PDF-Araci.html"
' =====================================================================

Private Const ARAC_YOLU As String = ""

Private Const wdExportFormatPDF As Long = 17
Private Const wdExportOptimizeForPrint As Long = 0
Private Const wdExportAllDocument As Long = 0
Private Const wdExportDocumentContent As Long = 0
Private Const wdExportCreateHeadingBookmarks As Long = 1

Public Sub TJSDS_PDF()
    Dim doc As Object, pdfPath As String, baseName As String
    Dim p As Long, ans As Long, eski As Boolean, msg As String, fso As Object

    If Documents.Count = 0 Then
        MsgBox U("\u00D6nce makalenin .docx dosyas\u0131n\u0131 a\u00E7\u0131n."), vbExclamation, "TJSDS PDF"
        Exit Sub
    End If
    Set doc = ActiveDocument

#If Mac Then
    MsgBox U("Bu makro Windows i\u00E7indir.\n\nMac'te: Dosya > Farkl\u0131 Kaydet > Dosya Bi\u00E7imi: PDF > ""Yazd\u0131rma i\u00E7in en iyisi"" se\u00E7ene\u011Fiyle .docx ile ayn\u0131 ada kaydedin.\n\n""Elektronik da\u011F\u0131t\u0131m ve eri\u015Filebilirlik i\u00E7in en iyisi"" se\u00E7ene\u011Fini KULLANMAYIN: dosyay\u0131 Microsoft'un \u00E7evrimi\u00E7i hizmetine g\u00F6nderir."), vbInformation, "TJSDS PDF"
    Exit Sub
#End If

    If doc.Path = "" Then
        MsgBox U("Belge hen\u00FCz kaydedilmemi\u015F. \u00D6nce .docx olarak kaydedin."), vbExclamation, "TJSDS PDF"
        Exit Sub
    End If
    If LCase$(Left$(doc.Path, 4)) = "http" Then
        MsgBox U("Belge OneDrive/SharePoint adresinden a\u00E7\u0131lm\u0131\u015F. PDF'in buluta yaz\u0131lmamas\u0131 i\u00E7in dosyan\u0131n bilgisayar\u0131n\u0131zdaki kopyas\u0131n\u0131 a\u00E7\u0131p yeniden deneyin."), vbExclamation, "TJSDS PDF"
        Exit Sub
    End If
    If LCase$(Right$(doc.Name, 5)) <> ".docx" Then
        If MsgBox(U("Etkin belge bir .docx dosyas\u0131 de\u011Fil (") & doc.Name & U("). Yine de devam edilsin mi?"), vbYesNo + vbQuestion, "TJSDS PDF") <> vbYes Then Exit Sub
    End If
    If Not doc.Saved Then
        ans = MsgBox(U("Belgede kaydedilmemi\u015F de\u011Fi\u015Fiklikler var.\n\nDenetim arac\u0131 kaydedilmi\u015F .docx dosyas\u0131n\u0131 okuyaca\u011F\u0131 i\u00E7in PDF ile ayn\u0131 olmas\u0131 gerekir. Kaydedip devam edilsin mi?"), vbYesNoCancel + vbQuestion, "TJSDS PDF")
        If ans = vbCancel Then Exit Sub
        If ans = vbYes Then doc.Save
    End If

    baseName = doc.Name
    p = InStrRev(baseName, ".")
    If p > 1 Then baseName = Left$(baseName, p - 1)
    pdfPath = doc.Path & Application.PathSeparator & baseName & ".pdf"

    Set fso = CreateObject("Scripting.FileSystemObject")
    If fso.FileExists(pdfPath) Then
        If MsgBox(U("Bu adla bir PDF zaten var:\n") & pdfPath & U("\n\n\u00DCzerine yaz\u0131ls\u0131n m\u0131?"), vbYesNo + vbQuestion, "TJSDS PDF") <> vbYes Then Exit Sub
    End If

    Application.StatusBar = U("TJSDS: PDF olu\u015Fturuluyor\u2026")
    eski = False
    On Error Resume Next
    doc.ExportAsFixedFormat2 OutputFileName:=pdfPath, ExportFormat:=wdExportFormatPDF, _
        OpenAfterExport:=False, OptimizeFor:=wdExportOptimizeForPrint, Range:=wdExportAllDocument, _
        Item:=wdExportDocumentContent, IncludeDocProps:=True, KeepIRM:=True, _
        CreateBookmarks:=wdExportCreateHeadingBookmarks, DocStructureTags:=True, _
        BitmapMissingFonts:=False, UseISO19005_1:=False, OptimizeForImageQuality:=True
    If Err.Number = 438 Then
        ' Eski Word surumu: ExportAsFixedFormat2 yok (goruntu kalitesi secenegi de yok)
        Err.Clear
        eski = True
        doc.ExportAsFixedFormat OutputFileName:=pdfPath, ExportFormat:=wdExportFormatPDF, _
            OpenAfterExport:=False, OptimizeFor:=wdExportOptimizeForPrint, Range:=wdExportAllDocument, _
            Item:=wdExportDocumentContent, IncludeDocProps:=True, KeepIRM:=True, _
            CreateBookmarks:=wdExportCreateHeadingBookmarks, DocStructureTags:=True, _
            BitmapMissingFonts:=False, UseISO19005_1:=False
    End If
    If Err.Number <> 0 Then
        msg = U("PDF olu\u015Fturulamad\u0131.\n\nHata ") & Err.Number & ": " & Err.Description & _
              U("\n\nPDF ba\u015Fka bir programda (\u00F6r. Acrobat) a\u00E7\u0131ksa kapat\u0131p yeniden deneyin.")
        Err.Clear
        On Error GoTo 0
        Application.StatusBar = False
        MsgBox msg, vbCritical, "TJSDS PDF"
        Exit Sub
    End If
    On Error GoTo 0
    Application.StatusBar = False

    msg = U("PDF olu\u015Fturuldu:\n") & pdfPath & _
          U("\n\n\u015Eimdi TJSDS PDF arac\u0131n\u0131n sayfas\u0131na bu .docx ve .pdf dosyalar\u0131n\u0131 b\u0131rak\u0131n: \u00F6zg\u00FCn g\u00F6rseller geri konur, yer imleri, belge \u00F6zellikleri ve ba\u011Flant\u0131lar tamamlan\u0131r, denetim raporu \u00E7\u0131kar.")
    If eski Then msg = msg & U("\n\nNot: Bu Word s\u00FCr\u00FCm\u00FC eski PDF komutunu kulland\u0131. Raporu kontrol edin; m\u00FCmk\u00FCnse Microsoft 365 / Word 2019+ kullan\u0131n.")
    MsgBox msg, IIf(eski, vbExclamation, vbInformation), "TJSDS PDF"

    If Len(ARAC_YOLU) > 0 Then
        If LCase$(Left$(ARAC_YOLU, 8)) = "https://" Or fso.FileExists(ARAC_YOLU) Then
            On Error Resume Next
            doc.FollowHyperlink Address:=ARAC_YOLU, NewWindow:=True
            On Error GoTo 0
        End If
    End If
End Sub

' \uXXXX kacislarini Unicode karakterlere, \n'yi satir sonuna cevirir.
' (Dosya salt ASCII tutuldu: Windows dil ayari ne olursa olsun Turkce harfler bozulmaz.)
Private Function U(ByVal s As String) As String
    Dim i As Long, out As String, c As String
    i = 1
    Do While i <= Len(s)
        c = Mid$(s, i, 2)
        If c = "\u" And i + 5 <= Len(s) Then
            out = out & ChrW(Val("&H" & Mid$(s, i + 2, 4) & "&"))
            i = i + 6
        ElseIf c = "\n" Then
            out = out & vbCr
            i = i + 2
        Else
            out = out & Mid$(s, i, 1)
            i = i + 1
        End If
    Loop
    U = out
End Function
