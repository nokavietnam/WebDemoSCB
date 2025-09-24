using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Imazen.WebP;

namespace WebDemoSCB
{
    public partial class ConvertImage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Upload(object sender, EventArgs e)
        {
            string filename = Path.GetFileName(FileUpload.PostedFile.FileName);
            string contentType = FileUpload.PostedFile.ContentType;                                  

            if (contentType == "image/jpeg")
            {
                string filenameSave = DateTime.Now.Ticks.ToString() + Path.GetExtension(FileUpload.PostedFile.FileName);
                string saveLocation = Server.MapPath("ImagesSave") + "\\" + filenameSave;

                FileUpload.PostedFile.SaveAs(saveLocation);

                var webpFileName = DateTime.Now.Ticks.ToString() + ".webp";
                var webpFileNameLink = Server.MapPath("ImagesSave") + "\\" + webpFileName;
                using (Bitmap bitmap = new Bitmap(saveLocation))
                {
                    using (var saveImageStream = System.IO.File.Open(webpFileNameLink, FileMode.Create))
                    {
                        var encoder = new SimpleEncoder();
                        encoder.Encode(bitmap, saveImageStream, 50);
                    }
                }
                ImageJpg.ImageUrl = "/ImagesSave/" + filenameSave;
                ImageWebp.ImageUrl = "/ImagesSave/" + webpFileName;
            }

            lblMessage.Text = "File uploaded successfully.";

            
        }
    }
}