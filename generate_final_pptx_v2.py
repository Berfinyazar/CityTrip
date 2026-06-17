from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN
from pptx.enum.shapes import MSO_SHAPE

def create_expanded_premium_presentation():
    prs = Presentation()
    
    # Custom slide size (16:9)
    prs.slide_width = Inches(13.33)
    prs.slide_height = Inches(7.5)

    def add_background(slide, color):
        left = top = 0
        width = prs.slide_width
        height = prs.slide_height
        shape = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, left, top, width, height)
        shape.fill.solid()
        shape.fill.fore_color.rgb = color
        shape.line.fill.background()

    # Image Paths
    img_hero = r"C:\Users\Monster\.gemini\antigravity\brain\2d176876-b39d-4e09-b9d1-26f4e9946e31\city_trip_hero_1778170833057.png"
    img_map = r"C:\Users\Monster\.gemini\antigravity\brain\2d176876-b39d-4e09-b9d1-26f4e9946e31\smart_discovery_map_1778171529406.png"
    img_mood = r"C:\Users\Monster\.gemini\antigravity\brain\2d176876-b39d-4e09-b9d1-26f4e9946e31\mood_selection_ui_v2_1778171618615.png"
    img_relax = r"C:\Users\Monster\.gemini\antigravity\brain\2d176876-b39d-4e09-b9d1-26f4e9946e31\relaxed_beach_vibe_1778172389289.png"
    img_user = r"C:\Users\Monster\.gemini\antigravity\brain\2d176876-b39d-4e09-b9d1-26f4e9946e31\app_user_city_1778172544219.png"

    # --- Slide 1: Title ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(20, 20, 20))
    slide.shapes.add_picture(img_hero, Inches(0), Inches(0), height=Inches(7.5))
    box = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(7), Inches(0), Inches(6.33), Inches(7.5))
    box.fill.solid()
    box.fill.fore_color.rgb = RGBColor(30, 30, 30)
    box.line.fill.background()
    
    t_box = slide.shapes.add_textbox(Inches(7.5), Inches(2.5), Inches(5), Inches(1))
    p = t_box.text_frame.paragraphs[0]
    p.text = "CityTrip"
    p.font.bold = True
    p.font.size = Pt(66)
    p.font.color.rgb = RGBColor(255, 255, 255)
    
    s_box = slide.shapes.add_textbox(Inches(7.5), Inches(3.8), Inches(5), Inches(1))
    p = s_box.text_frame.paragraphs[0]
    p.text = "Şehri Keşfetmenin Akıllı Yolu"
    p.font.size = Pt(24)
    p.font.color.rgb = RGBColor(180, 180, 180)

    # --- Slide 2: Problem ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(240, 240, 240))
    title = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(12), Inches(1))
    p = title.text_frame.paragraphs[0]
    p.text = "Seyahatlerdeki Temel Sorunlar"
    p.font.bold = True
    p.font.size = Pt(40)
    p.font.color.rgb = RGBColor(40, 40, 40)
    
    txt = slide.shapes.add_textbox(Inches(1), Inches(1.5), Inches(11), Inches(5.5))
    tf = txt.text_frame
    tf.word_wrap = True
    points = [
        ("Vakit Kaybı", "Gidilecek yeri seçmek, gezmekten daha uzun sürebiliyor."),
        ("Bilgi Kirliliği", "Binlerce yorum ve mekan arasında kaybolmak motivasyonu düşürüyor."),
        ("Tekdüzelik", "Popüler listeler herkesi aynı noktalara yönlendiriyor, kişisel ilgi alanları göz ardı ediliyor."),
        ("Güvenilmez Veriler", "İnternetteki eski veya yanlış bilgiler yanlış planlamaya neden oluyor."),
        ("Ulaşım Zorluğu", "Mekanın tam olarak nerede olduğunu ve nasıl gidileceğini bilmemek stresi artırıyor.")
    ]
    for head, desc in points:
        p = tf.add_paragraph()
        p.text = f"• {head}"
        p.font.bold = True
        p.font.size = Pt(22)
        p.font.color.rgb = RGBColor(231, 76, 60)
        p2 = tf.add_paragraph()
        p2.text = f"  {desc}"
        p2.font.size = Pt(16)

    # --- Slide 3: Solution ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(255, 255, 255))
    slide.shapes.add_picture(img_user, Inches(0.5), Inches(1.5), height=Inches(5))
    
    title = slide.shapes.add_textbox(Inches(7), Inches(1), Inches(6), Inches(1))
    p = title.text_frame.paragraphs[0]
    p.text = "CityTrip Nasıl Çözer?"
    p.font.bold = True
    p.font.size = Pt(36)
    
    desc = slide.shapes.add_textbox(Inches(7), Inches(2.5), Inches(5.8), Inches(4))
    tf = desc.text_frame
    tf.word_wrap = True
    p = tf.paragraphs[0]
    p.text = "CityTrip, seyahat planlamayı bir yük olmaktan çıkarıp bir keyfe dönüştürür. Kullanıcıyı merkeze alan tasarımıyla, karmaşık seçenekleri basit ve anlamlı kategorilere ayırır."
    p.font.size = Pt(22)

    # --- Slide 4: Mood Selection ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(30, 30, 30))
    slide.shapes.add_picture(img_mood, Inches(7.5), Inches(1), width=Inches(5))
    
    title = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(6), Inches(1))
    p = title.text_frame.paragraphs[0]
    p.text = "Mood-Based Smart Discovery"
    p.font.bold = True
    p.font.size = Pt(34)
    p.font.color.rgb = RGBColor(255, 255, 255)
    
    desc = slide.shapes.add_textbox(Inches(0.5), Inches(2), Inches(6.5), Inches(5))
    tf = desc.text_frame
    p = tf.paragraphs[0]
    p.text = "Uygulamanın kalbinde yer alan bu özellik, kullanıcının o anki moduna göre akıllı bir filtreleme yapar. Saniyeler içinde en uygun rotayı belirler."
    p.font.size = Pt(20)
    p.font.color.rgb = RGBColor(200, 200, 200)

    # --- Slide 5: Adventurous & Cultural ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(44, 62, 80))
    
    title = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(12), Inches(1))
    p = title.text_frame.paragraphs[0]
    p.text = "Maceracı ve Kültürel Keşifler"
    p.font.bold = True
    p.font.size = Pt(36)
    p.font.color.rgb = RGBColor(255, 255, 255)
    
    txt = slide.shapes.add_textbox(Inches(1), Inches(2), Inches(11), Inches(5))
    tf = txt.text_frame
    p = tf.paragraphs[0]
    p.text = "• Adventurous: Doğa yürüyüşleri, dağ tırmanışları ve anıt ziyaretleri. (Örn: Nemrut Dağı, Koprulu Kanyon)"
    p.font.bold = True
    p.font.size = Pt(24)
    p.font.color.rgb = RGBColor(241, 196, 15)
    
    p2 = tf.add_paragraph()
    p2.text = "\n• Cultural: Tarihin derinliklerine yolculuk, müzeler ve arkeolojik alanlar. (Örn: Efes, Gobeklitepe, Topkapı Sarayı)"
    p2.font.bold = True
    p2.font.size = Pt(24)
    p2.font.color.rgb = RGBColor(52, 152, 219)

    # --- Slide 6: Relaxed & Urban ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(20, 20, 20))
    slide.shapes.add_picture(img_relax, Inches(0), Inches(0), height=Inches(7.5))
    
    overlay = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0), Inches(5), Inches(13.33), Inches(2.5))
    overlay.fill.solid()
    overlay.fill.fore_color.rgb = RGBColor(0, 0, 0)
    overlay.fill.transparency = 0.4
    overlay.line.fill.background()
    
    txt = slide.shapes.add_textbox(Inches(0.5), Inches(5.2), Inches(12), Inches(2))
    tf = txt.text_frame
    p = tf.paragraphs[0]
    p.text = "Relaxed: Huzur arayanlar için sakin sahiller ve parklar. (Örn: Patara Plajı, Salda Gölü)"
    p.font.size = Pt(22)
    p.font.color.rgb = RGBColor(255, 255, 255)
    p2 = tf.add_paragraph()
    p2.text = "Urban: Şehrin ritmini sevenler için modern mekanlar ve simge kuleler. (Örn: Galata Kulesi, Bodrum Kalesi)"
    p2.font.size = Pt(22)
    p2.font.color.rgb = RGBColor(255, 255, 255)

    # --- Slide 7: Map Integration ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(250, 250, 250))
    slide.shapes.add_picture(img_map, Inches(7), Inches(1.5), height=Inches(5))
    
    title = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(6), Inches(1))
    p = title.text_frame.paragraphs[0]
    p.text = "İnteraktif Harita Entegrasyonu"
    p.font.bold = True
    p.font.size = Pt(34)
    
    desc = slide.shapes.add_textbox(Inches(0.5), Inches(2), Inches(6), Inches(4))
    tf = desc.text_frame
    tf.word_wrap = True
    p = tf.paragraphs[0]
    p.text = "Nominatim ve OpenStreetMap API'leri ile entegre çalışan sistemimiz, mekanların tam koordinatlarını sunar. Kullanıcılar gitmek istedikleri yerin lokasyonunu anlık olarak görebilir ve rota oluşturabilir."
    p.font.size = Pt(20)

    # --- Slide 8: Favorites ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(231, 76, 60))
    
    title = slide.shapes.add_textbox(Inches(2), Inches(2), Inches(9), Inches(1))
    p = title.text_frame.paragraphs[0]
    p.text = "Kişisel Favoriler Listesi"
    p.alignment = PP_ALIGN.CENTER
    p.font.bold = True
    p.font.size = Pt(44)
    p.font.color.rgb = RGBColor(255, 255, 255)
    
    desc = slide.shapes.add_textbox(Inches(2), Inches(3.5), Inches(9), Inches(2))
    p = desc.text_frame.paragraphs[0]
    p.text = "Beğendiğiniz mekanları favorilerinize ekleyerek kendi seyahat planınızı oluşturun. Verileriniz yerel hafızada güvenle saklanır, böylece uygulamayı her açtığınızda rotanız hazır olur."
    p.alignment = PP_ALIGN.CENTER
    p.font.size = Pt(24)
    p.font.color.rgb = RGBColor(255, 255, 255)

    # --- Slide 9: User Experience ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(245, 245, 245))
    
    title = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(12), Inches(1))
    p = title.text_frame.paragraphs[0]
    p.text = "Kullanıcı Deneyimi (UX) Prensiplerimiz"
    p.font.bold = True
    p.font.size = Pt(36)
    
    txt = slide.shapes.add_textbox(Inches(1), Inches(2), Inches(11), Inches(4))
    tf = txt.text_frame
    ux_points = [
        ("Sadelik", "Karmaşık menülerden arındırılmış, görev odaklı akış."),
        ("Hız", "Flutter'ın 60 FPS performansı ile akıcı geçişler."),
        ("Görsellik", "Premium bir his veren yüksek çözünürlüklü görseller ve modern tipografi.")
    ]
    for head, d in ux_points:
        p = tf.add_paragraph()
        p.text = f"• {head}: {d}"
        p.font.size = Pt(24)
        p.font.color.rgb = RGBColor(44, 62, 80)

    # --- Slide 10: Technical Architecture ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(33, 33, 33))
    
    title = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(12), Inches(1))
    p = title.text_frame.paragraphs[0]
    p.text = "Teknik Altyapı ve Güvenlik"
    p.font.bold = True
    p.font.size = Pt(36)
    p.font.color.rgb = RGBColor(255, 255, 255)
    
    txt = slide.shapes.add_textbox(Inches(1), Inches(2), Inches(11), Inches(4))
    tf = tech_box.text_frame if 'tech_box' in locals() else tf # Fallback
    techs = [
        ("Frontend", "Dart & Flutter Framework"),
        ("Backend", "ASP.NET Core 8.0 Web API"),
        ("Veritabanı", "SQLite & Entity Framework Core"),
        ("Harita", "Nominatim (OSM) Entegrasyonu")
    ]
    tf.clear()
    for label, val in techs:
        p = tf.add_paragraph()
        p.text = f"{label}: "
        p.font.bold = True
        p.font.size = Pt(26)
        p.font.color.rgb = RGBColor(46, 204, 113)
        p.add_run().text = val
        p.font.color.rgb = RGBColor(255, 255, 255)

    # --- Slide 11: Future Vision ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(240, 240, 240))
    
    title = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(12), Inches(1))
    p = title.text_frame.paragraphs[0]
    p.text = "Gelecek Vizyonu"
    p.font.bold = True
    p.font.size = Pt(36)
    
    txt = slide.shapes.add_textbox(Inches(1), Inches(2), Inches(11), Inches(4))
    tf = txt.text_frame
    tf.word_wrap = True
    futures = [
        "Yapay Zeka Destekli Rota Planlama: Geçmiş tercihlerinize göre öğrenen algoritma.",
        "Sosyal Platform: Kullanıcıların kendi rotalarını paylaşabileceği bir ekosistem.",
        "Offline Mod: İnternet olmadan da harita ve mekan bilgilerine erişim."
    ]
    for f in futures:
        p = tf.add_paragraph()
        p.text = f"• {f}"
        p.font.size = Pt(22)

    # --- Slide 12: Thank You ---
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    add_background(slide, RGBColor(20, 20, 20))
    slide.shapes.add_picture(img_hero, Inches(0), Inches(0), height=Inches(7.5))
    
    overlay = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0), Inches(0), Inches(13.33), Inches(7.5))
    overlay.fill.solid()
    overlay.fill.fore_color.rgb = RGBColor(0, 0, 0)
    overlay.fill.transparency = 0.5
    overlay.line.fill.background()
    
    txt = slide.shapes.add_textbox(Inches(2), Inches(2.5), Inches(9), Inches(2))
    p = txt.text_frame.paragraphs[0]
    p.text = "Teşekkürler!"
    p.alignment = PP_ALIGN.CENTER
    p.font.bold = True
    p.font.size = Pt(72)
    p.font.color.rgb = RGBColor(255, 255, 255)
    
    prs.save('CityTrip_Final_Sunumu.pptx')
    print("Final expanded presentation updated successfully.")

if __name__ == "__main__":
    create_expanded_premium_presentation()
