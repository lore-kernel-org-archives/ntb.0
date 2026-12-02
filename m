Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.228.100
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796218528;
	b=zA/UXfw9JQ4VNf1O7CmW7s1TWnCBqEVm03YZy78SQG+2W5eE4Y/geBB//7jiNYKi9YoM
	 yESolZy5y0S9aFyM6zDbVY87pbGMli1PeWkjMTRk2qDUOD7dPO6V7wvaewHIHdT5XXw9Z
	 bYXc3lJ8IWXQPAuSK1N/owa7K3GDdL/oQOiOAChZHCTN5yf6HXcVZwKVfFkKreFUjbcRk
	 H9JH2zbW0AxwWNfGdfXHpf1FoovbaALo85IiyGdZ3cIW1mLk92vjdbz2VGRBdtdj6HT8Y
	 aLa+GFrtsJc0eIUIkwYyuq/ZhQe0i7NMfubOFAMsGGk5Pkko6h9qegEDDQ3dC/vsW0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218528;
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
	bh=dvQx4QNu3AObCCEqD/l7/f8UyuCzi80oSqs/Q3o1zQU=;
	b=GIHt9CA1KiZfB2F8tuGbADR/R48oPCl8rhKtwVRwvE8UNP2qeUXc1UkdfAbjsip4rg75
	 3xWzmtGcXE6wTH6qB7gBLAA3UH/La8w5NXpnKVtXfjs/4tbJjoHV1RFYV34T4SBA5bm1A
	 NxSeOtMgCnVlTL8ZPV6bdUg6vsImn5JQszZohYZPFUlamcuTkqxQb/C1oIvIpPkF8NJIB
	 sJHsntWebn3X72zN4FMZTvSixE26Vp/uwdEx10Gei+qK59SGeCnPd2V+hPNq8Cjp96R5K
	 WtkQoZ8Tact95R/E2BdUZSjEH/RkZieXxDD685WY63yayL1/XRKNuEb/UUqCES4+GTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=fail reason="signature verification failed" header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Fdj4T9jB;
	arc=fail smtp.remote-ip=52.101.228.100
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11020100.outbound.protection.outlook.com [52.101.228.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C7F606A32D;
	Wed,  2 Dec 2026 13:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C7F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Fdj4T9jB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qLktHTztrq3bscYBeBocoOqS8Zr/jWNgMpCnNAYp7Vx4siNn2/FtozEQBydEv8Tjstf2iwwDmAufrMtcN/ZGz2aOmw6oxWII+qTRfzYHO4qVavaWW1NE2MiqAd1HYCJknq3Qh+z79l+uoq2geHMPJ99r9bALjB9C8nOM3xfMbEYeOV+UQqKwNLvCbRY9D7g7yRRooL1U5eA/duPz5oJVfG0BXdUk7bmdaq8iwzcDoDcVx8pmmMe1zYsEpkNyb4lkyCCoqAjiW1Kt3boGpxWn6HXtY13lAFs9WOJnNv0OmGYpQIgGx3Jm+T0S1DREEFR0qXZbxr9dq5IW6nEg+ScU3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lKuOkDBXeaE5A2dkqzneTQD0oR/a13OrHnBqCGJ9Chc=;
 b=e+v2nDwnQabYW6NnMBT+2qnCyCc0VCDC2YrPldFXTD9QZoAYt2HBFSxZjb+lZw8FkWuIAp9RMJXsEgmR0itr0awLRUBGCWri0rrZZAk8YBZoSPVpZ3MTPvGbS8s5/B8IULyYE7BXHMboCd7kUP41N1e9TACptOt+7pjIfFcT7cCWQ9V8TG7CoL8EQB6P6rDLuD2DWRxU3dxWAgX62xDuUUXNFexPtR0V1hWOR8YJHp3PkRpW+ERBMX040/elf1Qg+d1bnY4OEIIbsnbn+4YxLQzuvAM604Ascizth+NiR+iZrHnbqWQfoHGGOpvOT3/p/9qq/v93GKpv4hT6HEClfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lKuOkDBXeaE5A2dkqzneTQD0oR/a13OrHnBqCGJ9Chc=;
 b=Fdj4T9jBZfVwR+fUUVWXlPfyTawJU+HYrpOfIiucmNlvvE0OuCU93llVr3DrmsIAGkCPywsCBcVCy8KdDsXhvhnQiZuZeokj1aF0bxbohjni3RLykicrUey5W75wMVlYlFC1/qonk0iISGygeSKA3QovkbeW+fJETtkhSWOnV3I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by OSBP286MB5983.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:3f7::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:35:23 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 13:35:23 +0000
Date: Wed, 2 Dec 2026 22:35:22 +0900
From: Koichiro Den <den@valinux.co.jp>
To: sashiko-reviews@lists.linux.dev
Cc: ntb@lists.linux.dev
Subject: Re: [PATCH v4 12/15] NTB: ntb_transport: Prepare remote RX info
 accesses for MW teardown
Message-ID: <aw_YzPZjUGCS1atP@z790sl>
References: <20261127020533.2481725-1-den@valinux.co.jp>
 <20261127020533.2481725-13-den@valinux.co.jp>
 <sashiko-outbox-236448@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-236448@kernel.org>
X-ClientProxiedBy: TYCP286CA0327.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::20) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: a716da14-86be-4613-d4c9-08df50791e12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|23010399003|366016|1800799024|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261102130727099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	O4cp52K4Tl6MQvuBhROylRhPiGjH4aurg1S2VpWYoWMq0c8FQWBDzhXDcwHEPt9POYhVp3WqR9YrPF3VO1cvdr/b9AxwOsBdn6/3MLh54cVK6IXJwRpr8smMw6Ghp3yCLjqlJhW5NFAwv6rQ2DNss4VoEGzPhEpCFx0pLt9BPGKPXR+tTjfLTN5ElLcvdoqO4T2qiQvPLtvJpVv0WfzYyujp6K3iJfYprfKGlwqkT9KBmNgDStz4xN8SQjxiP1uT5jURiRRafTGbGkLntIJM1jnbruQ1xKPooqrGZcoXNfCJINC/KT/u7osl+nUi7UqPLOMfWf5kE+eA8efjUHxwKVITJIFd8CH6iL976P5t9YSOzWTBIupePOLrc9hTJCB6n+92jtr3yU5DYWrZX8Efdy10qu/SA+bgS6IPnjxUCgIZXW2o5Aij+W+i5GA/7i5IVbcO5naC0tym7G/bl6idRKHNgm0zizLSXbkaKKgmqM44qG1CPxUu4IisxWln2lgl/ZDeligAyfxeZTpYrJOnBno+y+PQYuoNew5lVlCJTsK+jri0AgcEIyYy3dMSu/0xb1p2hTQXqt4gGdx7bgqWy/wP+pn+YJ0fl/Je3kzVUMs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(23010399003)(366016)(1800799024)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261102130727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?uCsskExEMzf8W8SA34HqforE+f+fhvRuG7QOFzWGr1zxHxHdQUHCAI5sVv?=
 =?iso-8859-1?Q?yzglkGMUoOmEC4Gm87TKUhYyvs4SmxXcqg+5Di2+y3bsFj0Im+AqB359bx?=
 =?iso-8859-1?Q?N/jXL0Pn9soFAaecBH465lhvdMlIUIapcGeqEA4xDJHocokSKdpAu/+baJ?=
 =?iso-8859-1?Q?2g440KS2+XlCkDNEdE9dnVnL8wyrmiQc3SZCIorwkwlkcUvmdMy92XSrd2?=
 =?iso-8859-1?Q?d6rHyoFrF+kQsHPthvxIQktLqTSVvIDqeNUIf0YpdotrbpJ3FvwaXe/w7V?=
 =?iso-8859-1?Q?uMcg4c9tqOBiAWjoOCjnMPslQqhyvYssVpr7TpwS+ZCAVR6uPgXlk+gQt7?=
 =?iso-8859-1?Q?2uR/Poenxp8YSHoRpRiphucHYF+oD6kkw0rCeDYGTyPIMrxdqh60Lo2MT3?=
 =?iso-8859-1?Q?ooKI8Vskbq573hnMl3XCA9ay29QSblK/YcbRiHvduL6W0u9qftP6Sho8Eu?=
 =?iso-8859-1?Q?UGlA/QV6QCLmns0JSRXms5M9ov18ilxtRTO2utUw1eghKw2IHxgh/RIj4P?=
 =?iso-8859-1?Q?28JOp+ent5DP9Vdx9SP7J+cHYKRr/vyYNv1M3rCv8VMnfKVn5lQMC1t8rL?=
 =?iso-8859-1?Q?6Tw44isyxvJe7UvVLMJlqXJ4gDPcYWn0LZqhUpR1SACVdcELtQAZw+NvHf?=
 =?iso-8859-1?Q?iRqnmc8A+BSvCpiWTMxR+HoByln7VaqPA3FMYZc/s/6Q5WHyy39gnF6N7l?=
 =?iso-8859-1?Q?XdeOSHP5mlkXDMbVDRdx8L5Xrx977e2LaOMCH8WYy4LrQTPWq0XD9gm7+q?=
 =?iso-8859-1?Q?IRtV3eYKcYpBOuW/t8hWaIXEsCOuxzBvZm2MqOinSr+aGDSULCI6Kh/NSc?=
 =?iso-8859-1?Q?cxRpgyVvQ6i8MFCMSnZOsCCTgLkeZiOR8sG3apAdGQn/jh3HZdAr4rARbk?=
 =?iso-8859-1?Q?UsibItdQphobW/OUxuua61roqM1aLyZbeLIUl4xTynKHD4ChN2zQ40PORT?=
 =?iso-8859-1?Q?iAQEsrvzZtUXWNEraKym9gx14PGLtPJML+KhJml6gtPq832M2BQj/bqAd2?=
 =?iso-8859-1?Q?agfPB31TQdEZ5YaAwb5gBWbrDlxOf16g6xzNlkz/p9+PWgL88OA9/B7t4R?=
 =?iso-8859-1?Q?n9LPjY71aczLSxqpPD9kZ3yNuPCHX4s4s+5yxeq4MHqv0zb/zqzsoXIOFa?=
 =?iso-8859-1?Q?6I15BzZc1EytP3ncFHf8dhOzTbC0kgdTJOfIo/N7pjHJdSao6qDA7ftfBb?=
 =?iso-8859-1?Q?M13oq1u/WkZkPdX6JUwedyjXkaJVMrgC2zMq/hLBYjACqx9t8tREgubHQ+?=
 =?iso-8859-1?Q?6RMWh68PFIr71I7702ME2tHrEnFC606y5L2NhbqSIzooUi8KC9JY7Ni5aU?=
 =?iso-8859-1?Q?ggMIVKg/Yf94CyFI/wbdx2hx+RlIxT9EO6yJapSyq3v95V5PwIKDjV06Pl?=
 =?iso-8859-1?Q?mSUo6xdrCPmlHgXJz+BpWDyLehVz4UOl0b34GcqKNCV1sD610ctXxXnYAr?=
 =?iso-8859-1?Q?Wal8REYvCkDqW6bdXhIuEfqfTiXEf6Sa9zzXVKxC9oeLAo4LV/+URHDUNm?=
 =?iso-8859-1?Q?spBpotsc3zguwIsFQOEMs2HSK7AmIU+5/OtcbA24hxKNNDrjf7b09j5qgW?=
 =?iso-8859-1?Q?W9e5QzEMC3pIiPkedP/icPH39802B3B2hjXKa2TlWwlrXoxq5CC8JZsHmz?=
 =?iso-8859-1?Q?7PJ94z+GxdeDVQ78VUO0W/pQ9Jtg8NxNyF3h2UOFgcheTKeY13GlWIFjZg?=
 =?iso-8859-1?Q?AfbOPUXCVGTs/AWRvJtNTtlwN47XJrRqGtGFFG4eHghPsQOHjS3Akk4jWc?=
 =?iso-8859-1?Q?iH42Pab2J4nPmYmlgAq9CXy3styu9yCRlmF56KsM1iPDu0g9CZzrXevd4F?=
 =?iso-8859-1?Q?1dGNCbLK+8csh+7vGS59mpU3cDLjGwWO6fHTCytU/+vLZ7xgbvNP?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: a716da14-86be-4613-d4c9-08df50791e12
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:35:23.7034
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9yrxCokop6+i/PDnas7tGJAScepKN7GEU+Jh7x37d31K7XpwoRblrj82Msd/WEdcmaIy2lIefa9blDYKD8V4Wg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSBP286MB5983

On Fri, Nov 27, 2026 at 02:21:12AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ntb: TOCTOU use-after-free on remote_rx_info during MW teardown
> --

Note this is a pre-existing issue, already flagged by Sashiko in v2 thread:
https://lore.kernel.org/r/20260910043152.9C2EE1F000FF@smtp.kernel.org/
IOW, this is not a regression introduced by this series.

We discussed leaving the broader fix for separate work in the thread, and Dave
was fine with that:
https://lore.kernel.org/r/82407c03-e208-41b9-a9ca-6a5bbe60f3a7@intel.com/

I'd prefer to keep that for this series.

Best regards,
Koichiro Den

> 
> commit 19817e05f16664b733ed390594b75eacca761094
> Author: Koichiro Den <den@valinux.co.jp>
> 
> NTB: ntb_transport: Prepare remote RX info accesses for MW teardown
> 
> This commit updates qp->remote_rx_info accesses to use READ_ONCE() and
> WRITE_ONCE() and check for NULL in preparation for clearing remote_rx_info
> during memory window teardown, and removes the redundant free-entry
> warning in ntb_async_tx().
> 
> > diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
> > index 0c661558a5ebe..fa53fcb87bad5 100644
> > --- a/drivers/ntb/ntb_transport.c
> > +++ b/drivers/ntb/ntb_transport.c
> [ ... ]
> > @@ -2559,8 +2564,14 @@ EXPORT_SYMBOL_GPL(ntb_transport_max_size);
> >  
> >  unsigned int ntb_transport_tx_free_entry(struct ntb_transport_qp *qp)
> >  {
> > +	struct ntb_rx_info *remote_rx_info = READ_ONCE(qp->remote_rx_info);
> >  	unsigned int head = qp->tx_index;
> > -	unsigned int tail = qp->remote_rx_info->entry;
> > +	unsigned int tail;
> > +
> > +	if (!remote_rx_info)
> > +		return 0;
> > +
> > +	tail = remote_rx_info->entry;
> >  
> >  	return tail >= head ? tail - head : qp->tx_max_entry + tail - head;
> >  }
> 
> [Severity: High]
> Can ntb_transport_tx_free_entry(), ntb_qp_debugfs_stats_show(), and
> ntb_qp_link_down_reset() still access freed DMA memory if ntb_free_mw()
> runs between READ_ONCE(qp->remote_rx_info) and the dereference of
> remote_rx_info->entry?
> 
> qp->remote_rx_info points into the inbound MW DMA buffer allocated in
> ntb_alloc_mw_buffer() and freed by dma_free_attrs() in ntb_free_mw().
> In the next commit in the series, commit "NTB: ntb_transport: Clear QP
> pointers when freeing an MW", ntb_free_mw() clears qp->remote_rx_info
> with WRITE_ONCE() and immediately frees the buffer without waiting for
> concurrent lockless readers or writers to finish:
> 
> CPU0                                  CPU1
> ntb_netdev_tx_timer()
>   ntb_transport_tx_free_entry(qp)
>     remote_rx_info =
>       READ_ONCE(qp->remote_rx_info);
>     if (!remote_rx_info)
>                                       ntb_transport_link_cleanup_work()
>                                         ntb_transport_link_cleanup()
>                                           ntb_free_mw()
>                                             WRITE_ONCE(qp->remote_rx_info,
>                                                        NULL);
>                                             dma_free_attrs(...);
>     tail = remote_rx_info->entry;  <-- use-after-free
> 
> During runtime link-down cleanup, ntb_qp_link_cleanup() notifies the
> client to stop the subqueue, but does not stop ntb_netdev_tx_timer() or
> serialize against in-flight ntb_qp_debugfs_stats_show() reads or
> ntb_transport_link_down() -> ntb_send_link_down() ->
> ntb_qp_link_down_reset() writes.  Any caller delayed after loading a
> non-NULL remote_rx_info will read or write the freed DMA buffer.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261127020533.2481725-1-den@valinux.co.jp?part=12
