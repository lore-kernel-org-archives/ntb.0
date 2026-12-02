Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.229.142
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796218740;
	b=FaFSBnMUDxt8zA4GOyNuryDbW0h22nCGEbGEJJJre9tqHbj9qyMIiwEI39MWzzEzwl3t
	 vCLyF8jZlKp55PrA7uva5svIahgiCdM0lZp27D6KhIYMpWRSxPWXaKJfB8BEXHVKQzy96
	 36ADaLPtoqFYF+FosyE0PB6a+jCUrKOhH6cUWGQ6G4Jg/huFwpzSFmq6PolRWfFVv9lXJ
	 h4nSDjnWokMipMWKjm2XZSZfmLikMjN22+2qzVKwRDJZCWwkXTryzRGVC3i2ROpPstbtT
	 NuFm6ruV7oRQG2JloT8AAqk6UVdBXpIdUqGTGLPJSMKl2PGiNU3+BKMnfogQCrMkNgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218740;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=d6f4w7jUEeI7PC2GWCPfd8er02txkCTXOrjkWZOtfAQ=;
	b=aNjnG/HHQP0nEEys4mFZXGb1FRVX0+XABbO85UlWdTKSCy07g4KzGKIomQk1MORFpSyL
	 sWrKnYGx/TY0L3ViQUX3eIUh612tCJ4Sq4bjfoVWN4ytMiH8hv6Jl4wojjOIN3qlW8AY6
	 YBtHi8hQ3iIuq0wYgzIbzkVxMSGu9+fiClYc+hoRU0YxHNirHTzpB3fqQ8u02cJPySV3p
	 6zXdFAjS3JRbaNIytuoYA0BA5gZ6kZKsYTHrdQKNNHpRWZgKTkwIRCyTeW1FIRlfiII0N
	 giJAWhBAX74LjH39t7vcdHsu3PddtCHSU7tOk5weje9M5w+Q+SDDK4V0j6jo/nbULKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=fail reason="signature verification failed" header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b="Yk9/euGf";
	arc=fail smtp.remote-ip=52.101.229.142
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11020142.outbound.protection.outlook.com [52.101.229.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64907606A333;
	Wed,  2 Dec 2026 13:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64907606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Yk9/euGf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C7bow2rLsx56yxxkCiz8wOkW7UsrlmBs7P9ByTvLnUvZrrwJUElV3XKmT4Zhorv9Haw6yNNNc+OtU2VVi8EdoaV5aFPfPK1imLChXMAJeZRt+5lyWXwcSas1OlxQxpwIxWWL0DtiHfLMlvg7dWoU8IDzdKNEnGxPM1NoRfHl4PuqPpQLAvsggBK4YbhdNUBB4wHrVthZnZfJNP1fSug9pde7uq0zMl+LvpT2/QWY8W217vH62Gjfwg1MejfgPz0McyZtVSQxGRhayubpTw+d/blvJ/+O3Smw0w2QF3S4taikKEEqqaKWwg7qKXBMNQhVDd1mr7vs7a/xEYsfhilQtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H0aVYLqh5/FcyRrxKpPDaAaUmmr//9xpkeIqPvz107s=;
 b=QofE4I4dO2IlZI8fRngtYVkhV0F+3eD3fnyrCK/O1wUu5dP0v81hf8HtjivjrtNdxPI+GvTEKAjh4GDfl42J4xhtqvPh1YSt1vtU+7CW3xfeh8tRHomNo3s1s/jurGUKMfzAy76R2tpXHOjGXRuQtH7vp8kBZfEQ3B7zeWKC3oeh4bpX2r01jOdZfOV1yJavqliQXNEo0rbE+WtetmIa8LxAtjyWo5p2sYPTmegq5Fv21gVkcsth5xvElGBvoqsZ5G6EmyiuIKoKlwquHM9Ory1sAuamy/SWPgQ4e0yk77z46L1Iii/DXEGx7LqVLE8RL/0KiJIldkcfXicPHrK4pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H0aVYLqh5/FcyRrxKpPDaAaUmmr//9xpkeIqPvz107s=;
 b=Yk9/euGfRTbAvmfB+ARkPXwR27Ge8N/1v3z/qfKuGz7BSxM17zg56bRjYKmr6ODNTkBNW9EvPOO9YZAB8Upm8pmpZ+urKyob3MzmWv8V7fHcHHES10QGHKpsidfqRWjUmuCwBgLQPsIblAmrfpxjs3KPtNl8WY8IdMZ5wpq9/8M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by OSBP286MB5983.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:3f7::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:38:57 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 13:38:57 +0000
Date: Wed, 2 Dec 2026 22:38:56 +0900
From: Koichiro Den <den@valinux.co.jp>
To: sashiko-reviews@lists.linux.dev
Cc: ntb@lists.linux.dev
Subject: Re: [PATCH v4 13/15] NTB: ntb_transport: Clear QP pointers when
 freeing an MW
Message-ID: <aw_abm23-HVvt6AP@z790sl>
References: <20261127020533.2481725-1-den@valinux.co.jp>
 <20261127020533.2481725-14-den@valinux.co.jp>
 <sashiko-outbox-236450@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-236450@kernel.org>
X-ClientProxiedBy: TYCPR01CA0187.jpnprd01.prod.outlook.com
 (2603:1096:400:2b0::8) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|OSBP286MB5983:EE_
X-MS-Office365-Filtering-Correlation-Id: 969499c1-735c-43ae-8000-08df50799da9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|23010399003|366016|1800799024|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	r/AjXQC2ZqH7TlrzOzt6tIis+ki3qXGwsbpnlUlbgcu3yR2se0wzlCmWpRg6bHmKGe4NiSeoWp+Gn5XFEijYZ4qtBuLuO6vAH6g7mS+yUAp7s7o6noACRIet4xsSwh/DodhOXw4mvgTzFXZKtsdo56bGsldRv33T/krrqwpSqlVyMRc4XkX4zLszdVkabAPmk4aLeLq5/AgCpkB2uQxVAcv9RRbnCutsuN111hQ2UsoiT8I3fvnDbTc800gfuT3XBIn5wk1YWcwsn0OoTguh6YM1rbICE0mZiMdrI5dAH1EW8fhZ7+dwyeZCwVHhDcRVt5M1+mlms+yaa+V1m4XMCRHq1bV2yQ2I/pIUUqotLd5aSzzAbwtXBpwcfiwluRzUkoMHh2q4eAlOmT+ArNAlMHpoT1x2Xe98tJrcOM4n1hOwNlyR5wVJeZOxgEg0RLMhIImK2F8u7WY18LBA7QDFBeLqVXQS97sslUna1wNEnEwwosIAerl90xY6s8hXuqSEaeCPvhTJPx4ijBOVK4V4t8/B+Kubg4tgZxTSEnM8ffkSJKamE0cLjpfUgKjK+AxoQRrRuxSoAfC7XqGhLyvl+mHTYgLQgy3k+Bva7gWHGB0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(23010399003)(366016)(1800799024)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?g5WmBDGZahAEKXPHW6d6+DOAhwHCB/aWwx/A26g5OfoJ1H7OM8r55bV/DG?=
 =?iso-8859-1?Q?fB0Nd6Cx9PuAvvwL2tIKjy45qx9oK8RyK/kAQYbMgiosNCpJRFWXrQ1I8c?=
 =?iso-8859-1?Q?vofqua8sBId33Ft7Hnj7Zl1bGBR5C6fgv+qUo1YNc0FSj2xovziajg0ff9?=
 =?iso-8859-1?Q?Y4a6XwTcb7IR4WnWU7Wy4BkXkny4Xj2BdNCF4OaE8fuIaap9jFPQuinb/C?=
 =?iso-8859-1?Q?nqBbySYGsDYoPJjCLy8And7fw7fM1RWcs4pQOqkyU6rhsk9kiquwTwQaXn?=
 =?iso-8859-1?Q?xjyFLiQi6FcIn71p4AbXu8lzI1EDp1IkqOPFYdGGgKu2EZ81LNMMMGzgWV?=
 =?iso-8859-1?Q?vQFBWHqHVrsoxiL6QjyCHTYYLXKy2D5DxPIgx5HYlRW0SrCxXkunhtNCHE?=
 =?iso-8859-1?Q?BFrt+yolfsqQwdli0szcgtfmFUwPO93P+fs0iWgFg1F5vMOgXrD7FljKh9?=
 =?iso-8859-1?Q?fF3F9Zg/qC20tYiN27U3EHuTK/bUsmO+h2U3BziSL2hrLsRr2y88FXP3a0?=
 =?iso-8859-1?Q?oK/4tnISljVKx7lek3VQoftu1FU/o8kHFwbYx45Qe96wf+krbWP9zKCwTx?=
 =?iso-8859-1?Q?2dro/otwa+C6VCuhv4MxTHtSeioF+aYSa4Yg11IBgsybKHYC9MCbNiNMGc?=
 =?iso-8859-1?Q?P4KQfcRZKUAihbR2WlLTeCBJL6B61hbjVBen68/9GrNgvznaiMAX9DelYM?=
 =?iso-8859-1?Q?3aGBcALDBBLsK4dckjrb7PHqPgaV/JBvDPfcmkjpwmABxHjDdF8qVearIC?=
 =?iso-8859-1?Q?C1cvk0BEXW/M7Pfo/ctfkoX23WmBAi7sHFg5/g2KcWooLq4x/upUhH8CgR?=
 =?iso-8859-1?Q?jbKNN1tBM24CmxXe/6GEUY35NhYmtcnWlF/o8YJyVbhFQ+4BtdzlcFdxh0?=
 =?iso-8859-1?Q?leAvox0stBZoJSp1zt7lhYenjV+m4+8M8foORoMbQ80HJbaTcC1ayfDPhs?=
 =?iso-8859-1?Q?3kKSmxLwdbX2q3i/8mWHF4WlV95HDHWF/hPmjA4V/OuJTSmJMQXp2kajRV?=
 =?iso-8859-1?Q?CyINlcjrz/ru+QWHkqmzW5wa6Y52Ayr9/G6b6k3bKlx89dQCvUtQjxdPyB?=
 =?iso-8859-1?Q?J6xSVSBeNFKHTep1w6Za3+UBgCU0wbNKQDTywsUmghvq9NDE9PHAexh4QH?=
 =?iso-8859-1?Q?bpDAzjBnVOPgaVc3PtWUilGT4U1qFDcndkvt5sqaj2wMGaW1pDwdWFmFit?=
 =?iso-8859-1?Q?Li6nHiTdFoufh006E0LVSgVmmUvvo3XMurpBE53OCy1b87Y+vfQ4L2Zacr?=
 =?iso-8859-1?Q?MqT8lnLd2Zh3YxEsbFnqxjWYcrIjYOxkwFXCP6KVIt57EKptMTEEsoi31+?=
 =?iso-8859-1?Q?i9J6AEjG5j/97Uiug2bIkB1wzj3GW2jBY2tYMWh9cjHvxk4rsCiVCwvZWs?=
 =?iso-8859-1?Q?r+DazuTrrfizBLJbw3O5wTvXdO6WtbjK/WcWVlk0HRtb/un+Dtizw2cMej?=
 =?iso-8859-1?Q?pEO1AyRdUQOR/0S6SgmzkSKBDG4T+5S1iNVqtZ13ZaOxuDBnF2omm/uqau?=
 =?iso-8859-1?Q?f7BTsVX4lzLDLGFjoVFBn2vu6XlkinQJO/rpmw9ZN2z4XW7ZzGM/qz51ZL?=
 =?iso-8859-1?Q?tp4kv2FVvbpXCFrsJEjDHlLNZNvVIolCQNUwOcOPiNtfxBBlQa3z/aEdqZ?=
 =?iso-8859-1?Q?1VEB/REVZaTqzNwdWcHSnTw7smo+S1bD4J+jVoak0XkRlC4DNsLhZ9iCXx?=
 =?iso-8859-1?Q?2B0QnUZcK3EwltmOhvoO644Kf+jgTOD9vXaVN8LSIGIZ4rT3knliJdxMQp?=
 =?iso-8859-1?Q?AAI2GUd2O+Uu7n3sqz8SBHTTFqRu+Vk44BhUc2gOEqoVGMHbmJR2e8axWS?=
 =?iso-8859-1?Q?IA/If3r+QgJYXLod2PbWn8vq3E6Au02pad/PsyzkFlBuuWaMf2AH?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 969499c1-735c-43ae-8000-08df50799da9
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:38:57.7551
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y7SO6rbn16HA/6u+jimReIXttpvybRngG6Wxja3CcMfDqjzAbQbY+b2RLBajVl2AU5ANkUxvCoeZ5SdvCjj5XA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSBP286MB5983

On Fri, Nov 27, 2026 at 02:24:57AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ntb_transport: ntb_free_mw() frees MW without synchronizing
>   remote_rx_info
> --

This is the same pre-existing lifetime race already flagged by Sashiko during
the v2 review:
https://lore.kernel.org/r/20260910043233.57D091F000FF@smtp.kernel.org/
I'd prefer to handle the broader fix separately, as discussed (with Dave) in v2.

Best regards,
Koichiro Den

> 
> commit 6c932f2e3a5a220eb89ffa33367cf59f97e380ad
> Author: Koichiro Den <den@valinux.co.jp>
> 
> NTB: ntb_transport: Clear QP pointers when freeing an MW
> 
> This commit clears rx_buff and remote_rx_info in ntb_free_mw() for all QPs
> using a memory window before freeing its backing buffer.
> 
> > diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
> > index fa53fcb87bad5..be1ae3789da1d 100644
> > --- a/drivers/ntb/ntb_transport.c
> > +++ b/drivers/ntb/ntb_transport.c
> > @@ -782,10 +782,17 @@ static void ntb_free_mw(struct ntb_transport_ctx *nt, int num_mw)
> >  {
> >  	struct ntb_transport_mw *mw = &nt->mw_vec[num_mw];
> >  	struct device *dma_dev = ntb_get_dma_dev(nt->ndev);
> > +	unsigned int i;
> >  
> >  	if (!mw->virt_addr)
> >  		return;
> >  
> > +	/* Drop references from every QP using this MW. */
> > +	for (i = num_mw; i < nt->qp_count; i += nt->mw_count) {
> > +		nt->qp_vec[i].rx_buff = NULL;
> > +		WRITE_ONCE(nt->qp_vec[i].remote_rx_info, NULL);
> > +	}
> > +
> >  	ntb_mw_clear_trans(nt->ndev, PIDX, num_mw);
> >  	dma_free_attrs(dma_dev, mw->alloc_size, mw->alloc_addr,
> >  		       mw->original_dma_addr, DMA_ATTR_FORCE_CONTIGUOUS);
> 
> [Severity: Medium]
> Can concurrent lockless accesses to remote_rx_info still race with
> dma_free_attrs() here and trigger a use-after-free?
> 
> ntb_free_mw() clears remote_rx_info with WRITE_ONCE() and immediately frees
> mw->alloc_addr without waiting for readers or writers that already loaded a
> non-NULL remote_rx_info pointer via READ_ONCE().
> 
> For example, ntb_transport_link_down() runs without nt->link_event_lock
> when a client closes or changes MTU:
> 
> CPU0                                    CPU1
> ntb_transport_link_down(qp)
>   if (qp->link_is_up)
>     ntb_send_link_down(qp)
>       msleep(100)
>                                         ntb_transport_link_cleanup(nt)
>                                           ntb_qp_link_cleanup(qp)
>       ntb_qp_link_down_reset(qp)
>         rri = READ_ONCE(qp->remote_rx_info)
>                                           ntb_free_mw(nt, num_mw)
>                                             WRITE_ONCE(qp->remote_rx_info,
>                                                        NULL)
>                                             dma_free_attrs(...,
>                                                            mw->alloc_addr,
>                                                            ...)
>         rri->entry = ...  <-- use-after-free write
> 
> The same race applies to lockless readers in ntb_transport_tx_free_entry()
> (called from ntb_netdev_tx_timer() or TX completion handlers, which
> ntb_qp_link_cleanup() does not stop) and ntb_qp_debugfs_stats_show().
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261127020533.2481725-1-den@valinux.co.jp?part=13
