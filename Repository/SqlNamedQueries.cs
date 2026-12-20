namespace duck.rent_Services.Repository
{
    internal static class SqlNamedQueries
    {
        #region - Procedures
        public static string STORED_PROC_USP_GETITEMTYPE => "[Itm].[Getitemtype]";
        public static string STORED_PROC_USP_GETITEMTYPEBYID => "[Itm].[Getitemtypebyid]";
        public static string STORED_PROC_USP_INSERTITEMTYPE => "[Itm].[Insertitemtype]";
        public static string STORED_PROC_USP_DELETEITEMTYPE => "[Itm].[Deleteitemtype]";
        #endregion - Procedures

        #region - Table value parameters
        public static string UDTT_ITEMTYPE => "[Itm].[ItemTypeTableType]";
        public static string UDTT_ITEMTYPEID => "[Itm].[ItemTypeTableTypeId]";
        #endregion - Table value parameters
    }
}
