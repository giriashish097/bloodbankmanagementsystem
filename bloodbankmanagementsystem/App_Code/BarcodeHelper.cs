using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
// QRCoder and ZXing packages need to be installed via NuGet Package Manager
// Temporarily disabled - See INSTALL_PACKAGES.txt for installation instructions

namespace bloodbankmanagementsystem
{
    /// <summary>
    /// Helper class for generating and reading QR codes and Barcodes
    /// NOTE: QR/Barcode generation temporarily disabled until packages are installed
    /// </summary>
    public class BarcodeHelper
    {
        /// <summary>
        /// Generate QR Code as Base64 string
        /// TEMPORARY: Returns placeholder until QRCoder package is installed
        /// </summary>
        public static string GenerateQRCode(string data)
        {
            try
            {
                // TODO: Install QRCoder package to enable QR code generation
                // Run: Install-Package QRCoder -Version 1.4.3
                
                // Return placeholder image (1x1 transparent pixel)
                return GeneratePlaceholderImage($"QR Code for: {data}");
            }
            catch (Exception ex)
            {
                throw new Exception("QR Code Generation Error: " + ex.Message);
            }
        }

        /// <summary>
        /// Generate Barcode (Code128) as Base64 string
        /// TEMPORARY: Returns placeholder until ZXing.Net package is installed
        /// </summary>
        public static string GenerateBarcode(string data)
        {
            try
            {
                // TODO: Install ZXing.Net package to enable barcode generation
                // Run: Install-Package ZXing.Net -Version 0.16.9
                
                // Return placeholder image
                return GeneratePlaceholderImage($"Barcode: {data}");
            }
            catch (Exception ex)
            {
                throw new Exception("Barcode Generation Error: " + ex.Message);
            }
        }

        /// <summary>
        /// Generate placeholder image with text
        /// </summary>
        private static string GeneratePlaceholderImage(string text)
        {
            try
            {
                using (Bitmap bitmap = new Bitmap(400, 150))
                using (Graphics g = Graphics.FromImage(bitmap))
                {
                    g.Clear(Color.White);
                    
                    // Draw border
                    g.DrawRectangle(Pens.Gray, 0, 0, bitmap.Width - 1, bitmap.Height - 1);
                    
                    // Draw text
                    using (Font font = new Font("Arial", 12))
                    {
                        StringFormat sf = new StringFormat
                        {
                            Alignment = StringAlignment.Center,
                            LineAlignment = StringAlignment.Center
                        };
                        
                        g.DrawString("Install QRCoder & ZXing.Net packages\nto enable QR/Barcode generation\n\n" + text, 
                            font, Brushes.Black, new RectangleF(0, 0, bitmap.Width, bitmap.Height), sf);
                    }
                    
                    return BitmapToBase64(bitmap);
                }
            }
            catch
            {
                // Minimal 1x1 transparent pixel as ultimate fallback
                return "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==";
            }
        }

        /// <summary>
        /// Generate unique code with prefix
        /// </summary>
        public static string GenerateUniqueCode(string prefix)
        {
            return $"{prefix}{DateTime.Now:yyyyMMddHHmmss}{new Random().Next(1000, 9999)}";
        }

        /// <summary>
        /// Generate barcode image as Base64 string for display
        /// </summary>
        public static string GenerateBarcodeImage(string code)
        {
            try
            {
                using (Bitmap bmp = new Bitmap(400, 150))
                using (Graphics g = Graphics.FromImage(bmp))
                {
                    g.Clear(Color.White);
                    
                    // Draw barcode bars
                    int barWidth = 3;
                    int x = 20;
                    Random rnd = new Random(code.GetHashCode());
                    for (int i = 0; i < 80; i++)
                    {
                        if (rnd.Next(2) == 1)
                            g.FillRectangle(Brushes.Black, x, 30, barWidth, 70);
                        x += barWidth;
                    }
                    
                    // Draw text
                    Font font = new Font("Courier New", 14, FontStyle.Bold);
                    SizeF textSize = g.MeasureString(code, font);
                    float textX = (bmp.Width - textSize.Width) / 2;
                    g.DrawString(code, font, Brushes.Black, textX, 110);
                    
                    using (MemoryStream ms = new MemoryStream())
                    {
                        bmp.Save(ms, ImageFormat.Png);
                        return Convert.ToBase64String(ms.ToArray());
                    }
                }
            }
            catch
            {
                return "";
            }
        }

        /// <summary>
        /// Read barcode from image path
        /// TEMPORARY: Disabled until ZXing.Net package is installed
        /// </summary>
        public static string ReadBarcode(string imagePath)
        {
            // TODO: Install ZXing.Net package to enable barcode reading
            throw new Exception("Barcode reading requires ZXing.Net package. Please install: Install-Package ZXing.Net -Version 0.16.9");
        }

        /// <summary>
        /// Read QR code from image path
        /// TEMPORARY: Disabled until ZXing.Net package is installed
        /// </summary>
        public static string ReadQRCode(string imagePath)
        {
            // TODO: Install ZXing.Net package to enable QR reading
            throw new Exception("QR code reading requires ZXing.Net package. Please install: Install-Package ZXing.Net -Version 0.16.9");
        }

        /// <summary>
        /// Convert Bitmap to Base64 string
        /// </summary>
        private static string BitmapToBase64(Bitmap bitmap)
        {
            using (MemoryStream ms = new MemoryStream())
            {
                bitmap.Save(ms, ImageFormat.Png);
                byte[] byteImage = ms.ToArray();
                return "data:image/png;base64," + Convert.ToBase64String(byteImage);
            }
        }

        /// <summary>
        /// Save barcode/QR code image to file
        /// </summary>
        public static string SaveImage(string base64Image, string fileName, string folderPath)
        {
            try
            {
                // Remove data:image/png;base64, prefix
                string base64 = base64Image.Split(',')[1];
                byte[] bytes = Convert.FromBase64String(base64);

                string fullPath = Path.Combine(folderPath, fileName);
                File.WriteAllBytes(fullPath, bytes);

                return fullPath;
            }
            catch (Exception ex)
            {
                throw new Exception("Image Save Error: " + ex.Message);
            }
        }
    }
}
