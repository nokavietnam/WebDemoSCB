using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebDemoSCB
{
    public partial class ResizeImage : System.Web.UI.Page
    {
        protected string urlImage = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (urlImage == "")
            {
                WebpResize.ImageUrl = "/Images/test.webp?width=1000";
            }
        }

        protected void Resize(object sender, EventArgs e)
        {
            if (widthImage.Text.Length != 0)
                WebpResize.ImageUrl = "/Images/test.webp?width=" + widthImage.Text;
        }
    }
}