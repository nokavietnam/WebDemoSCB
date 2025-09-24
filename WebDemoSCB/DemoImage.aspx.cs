using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebDemoSCB
{
    public partial class DemoImage : System.Web.UI.Page
    {
        protected string srcImage { get; set; }
        protected void Page_Load(object sender, EventArgs e)
        {
            var webSupported = Request.AcceptTypes.Contains("image/webp");

            if (webSupported)
            {
                this.srcImage = "/Images/test.webp";
            }
            else
            {
                this.srcImage = "/Images/test.jpg";
            }

        }
    }
}