Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898930;
	b=K10ZdWGKMmxsNc0VY7BXiPR79ygUCWPGtMpVY1ErTrRMQH5FSsRWsJyzK9Aq74/Y62h7
	 T8Aa/JHUtzykkKw3Qkq9ipAQJgnQCe29IhWKP3mJVhs+AbOBrX/u7pjX4pR5sdNhrV4ZH
	 nR5nkY6YuFk6XS+oeRZUDSsdZF0hpMCl6XQyElLwZdsA3B2PBi55bpxadEADlt02KVhUF
	 OoSSuHEZ6p5Pf3qc6ri55W/J9KybxUd722VZ+b7eDLF2gVxGp1IvcoNVg38ojCGQNmjn5
	 b1IEwa5CP4bEHjvU1iDHw7WG/7csRCsUhwvpZ8B/LWP5eAyHgQSW+Gbrd6KJUiEMADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898930;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SUGvnL5X0TLvakuJ+sHcgZbiplZnFKoAc82UiyoRXIQ=;
	b=dXMP+R8UMDOGh3hYs4kFLv3+R/9predyQAuhz+84zFLBnht3rM8w+kcAgu/M/8Zo57+p
	 6liSb3+xkzsqt3TBXx+moBGwbFPGzWwZeymtlrNHRkibCB8Uq4+cVg5qo2cMljrVSqFkn
	 Ef7IKmdPcFXd0ILU1NNe7orlzqgGIs0cHTKQYQr7bL2882gdhMyD904clbdk6qzeoJ/fe
	 3/q/JqcpI6cSWnbdvPgHMWVt96WRN89tUO92HrlA/mDewGOFVMlSZcHMTz99F7F/jmOsO
	 vYgXEgZTTl2gWlR4ISOJhWpzCyKmYhj8r4bx/UKoa76sFMCL3FwL243f7wrnucXTqcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fUOynbTU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE29606A6A7;
	Thu, 10 Dec 2026 10:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fUOynbTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF1E1F00936;
	Thu, 10 Dec 2026 10:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796898930;
	bh=SUGvnL5X0TLvakuJ+sHcgZbiplZnFKoAc82UiyoRXIQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fUOynbTUlVpf2qR+caDdK9zG3It5u6EZ7zkYSADiO6gprPfG5LrP3d3Kvf8AhEv3k
	 NN/f1v5SOWZBWsjtD+OffnqvljVmV8e6yGYAn90iN0UiDgWOt/pZiG+oKSTo4YUspP
	 tdtOUkwGzDOaOerBVUtO33zN+RhrUgfvJxVAgrmI=
Date: Thu, 10 Dec 2026 11:35:27 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Johan Hovold <johan@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	security@kernel.org, Willy Tarreau <w@1wt.eu>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: security-bugs: add key points section
Message-ID: <2026121045-john-badland-8092@gregkh>
References: <20261210101755.2043272-1-johan@kernel.org>
 <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>

On Thu, Dec 10, 2026 at 11:26:48AM +0100, Geert Uytterhoeven wrote:
> Hi Johan,
> 
> On Thu, 10 Dec 2026 at 11:19, Johan Hovold <johan@kernel.org> wrote:
> > Add an introductory key points (tl;dr) section to highlight some
> > important but commonly overlooked instructions when reporting potential
> > security issues.
> >
> > Acked-by: Willy Tarreau <w@1wt.eu>
> > Signed-off-by: Johan Hovold <johan@kernel.org>
> 
> Thanks for your patch!
> 
> > --- a/Documentation/process/security-bugs.rst
> > +++ b/Documentation/process/security-bugs.rst
> > @@ -8,6 +8,17 @@ like to know when a security bug is found so that it can be fixed and
> >  disclosed as quickly as possible. If you are a maintainer and received
> >  a report, there is a section dedicated to you below.
> >
> > +Key points (tl;dr)
> 
> Upper-case "TL;DR" is more common.
> 
> > +------------------
> > +* Always verify findings against Documentation/process/threat-model.rst
> > +* Always verify findings against mainline (or latest kernel.org stable)
> > +* Always include a properly formatted patch with LLM-assisted reports
> 
> Shouldn't LLM-assisted reports be optional?

Of course they are, this is saying "if you have a LLM-assisted report,
it MUST have a patch with it."

Isn't English fun...

thanks,

greg k-h
