using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace practica
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void SUMAR_Click(object sender, EventArgs e)
        {
            try
            {
                lblResultado.Text = (Convert.ToDecimal(TextNum1.Text) + Convert.ToDecimal(TextNum2.Text)).ToString();
            }
            catch
            {
                LabelError.Text = "Por favor, ingrese números válidos.";
            }
        }
    }
}